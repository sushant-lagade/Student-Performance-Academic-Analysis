USE day_project_2;

-- 1. Display all student records
SELECT *
FROM student_performance;

-- 2. Display first 10 students
SELECT *
FROM student_performance
LIMIT 10;

-- 3. Total number of students
SELECT COUNT(*) AS Total_Students
FROM student_performance;

-- 4. Display all departments
SELECT DISTINCT Department
FROM student_performance;

-- 5. Department-wise student count
SELECT Department, COUNT(*) AS Total_Students
FROM student_performance
GROUP BY Department;

-- 6. Gender-wise student count
SELECT Gender, COUNT(*) AS Total_Students
FROM student_performance
GROUP BY Gender;

-- 7. Semester-wise student count
SELECT Semester, COUNT(*) AS Total_Students
FROM student_performance
GROUP BY Semester
ORDER BY Semester;

-- 8. Department-wise average marks
SELECT Department, ROUND(AVG(Average_Marks), 2) AS Avg_Marks
FROM student_performance
GROUP BY Department
ORDER BY Avg_Marks DESC;

-- 9. Gender-wise average marks
SELECT Gender, ROUND(AVG(Average_Marks), 2) AS Average_Marks
FROM student_performance
GROUP BY Gender;

-- 10. Semester-wise average marks
SELECT Semester, ROUND(AVG(Average_Marks), 2) AS Average_Marks
FROM student_performance
GROUP BY Semester
ORDER BY Semester;

-- 11. Pass and Fail student count
SELECT Result, COUNT(*) AS Total_Students
FROM student_performance
GROUP BY Result;

-- 12. Department-wise Pass and Fail count
SELECT Department, Result, COUNT(*) AS Total_Students
FROM student_performance
GROUP BY Department, Result
ORDER BY Department;

-- 13. Overall pass percentage
SELECT ROUND(
    SUM(CASE WHEN Result = 'Pass' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2
) AS Pass_Percentage
FROM student_performance;

-- 14. Department-wise pass percentage
SELECT Department,
ROUND(
    SUM(CASE WHEN Result = 'Pass' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2
) AS Pass_Percentage
FROM student_performance
GROUP BY Department
ORDER BY Pass_Percentage DESC;

-- 15. Department-wise average attendance
SELECT Department,
ROUND(AVG(Attendance_Percentage), 2) AS Average_Attendance
FROM student_performance
GROUP BY Department
ORDER BY Average_Attendance DESC;

-- 16. Department-wise highest and lowest marks
SELECT Department,
MAX(Average_Marks) AS Highest_Marks,
MIN(Average_Marks) AS Lowest_Marks
FROM student_performance
GROUP BY Department;

-- 17. Department-wise highest and lowest attendance
SELECT Department,
MAX(Attendance_Percentage) AS Highest_Attendance,
MIN(Attendance_Percentage) AS Lowest_Attendance
FROM student_performance
GROUP BY Department;

-- 18. Top 10 performing students
SELECT Student_ID, Student_Name, Department, Average_Marks
FROM student_performance
ORDER BY Average_Marks DESC
LIMIT 10;

-- 19. Bottom 10 performing students
SELECT Student_ID, Student_Name, Department, Average_Marks
FROM student_performance
ORDER BY Average_Marks ASC
LIMIT 10;

-- 20. Attendance band-wise Pass and Fail count
SELECT Attendance_Band, Result, COUNT(*) AS Total_Students
FROM student_performance
GROUP BY Attendance_Band, Result
ORDER BY Attendance_Band;

-- 21. Attendance band-wise student distribution
SELECT Attendance_Band, COUNT(*) AS Total_Students
FROM student_performance
GROUP BY Attendance_Band
ORDER BY Total_Students DESC;

-- 22. Students with attendance below 50%
SELECT Student_ID, Student_Name, Department, Attendance_Percentage
FROM student_performance
WHERE Attendance_Percentage < 50
ORDER BY Attendance_Percentage ASC;

-- 23. Students with attendance above 90%
SELECT Student_ID, Student_Name, Department, Attendance_Percentage
FROM student_performance
WHERE Attendance_Percentage > 90
ORDER BY Attendance_Percentage DESC;

-- 24. Students scoring 75 or above
SELECT Student_ID, Student_Name, Department, Average_Marks
FROM student_performance
WHERE Average_Marks >= 75
ORDER BY Average_Marks DESC;

-- 25. Students scoring between 60 and 75
SELECT Student_ID, Student_Name, Department, Average_Marks
FROM student_performance
WHERE Average_Marks BETWEEN 60 AND 75
ORDER BY Average_Marks DESC;

-- 26. Department-wise and semester-wise student distribution
SELECT Department, Semester, COUNT(*) AS Total_Students
FROM student_performance
GROUP BY Department, Semester
ORDER BY Department, Semester;

-- 27. Gender-wise Pass and Fail distribution
SELECT Gender, Result, COUNT(*) AS Total_Students
FROM student_performance
GROUP BY Gender, Result
ORDER BY Gender;

-- 28. Student performance categories
SELECT Student_ID, Student_Name, Average_Marks,
CASE
    WHEN Average_Marks >= 75 THEN 'Excellent'
    WHEN Average_Marks >= 60 THEN 'Good'
    WHEN Average_Marks >= 40 THEN 'Average'
    ELSE 'Needs Improvement'
END AS Performance_Category
FROM student_performance;

-- 29. Check duplicate student IDs
SELECT Student_ID, COUNT(*) AS Duplicate_Count
FROM student_performance
GROUP BY Student_ID
HAVING COUNT(*) > 1;

-- 30. Check missing values
SELECT COUNT(*) AS Rows_With_Missing_Values
FROM student_performance
WHERE Student_ID IS NULL
   OR Student_Name IS NULL
   OR Department IS NULL
   OR Gender IS NULL
   OR Semester IS NULL
   OR Average_Marks IS NULL
   OR Attendance_Percentage IS NULL
   OR Result IS NULL
   OR Attendance_Band IS NULL;