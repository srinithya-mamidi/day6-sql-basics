-- DAY 6: SQL AND DATABASES MINI PROJECT

-- 1. Create Students table
CREATE TABLE Students (
    student_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT UNIQUE,
    year INTEGER
);

-- 2. Create Courses table
CREATE TABLE Courses (
    course_id INTEGER PRIMARY KEY,
    course_name TEXT NOT NULL,
    duration INTEGER
);

-- 3. Create Enrollments table
CREATE TABLE Enrollments (
    enrollment_id INTEGER PRIMARY KEY,
    student_id INTEGER,
    course_id INTEGER,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);
-- Insert student records
INSERT INTO Students VALUES
(1, 'Asha', 'asha@example.com', 1),
(2, 'Rahul', 'rahul@example.com', 3),
(3, 'Meera', 'meera@example.com', 1),
(4, 'Kiran', 'kiran@example.com', 2),
(5, 'Priya', 'priya@example.com', 3);

-- Insert course records
INSERT INTO Courses VALUES
(101, 'SQL Foundations', 2),
(102, 'Web Development', 4),
(103, 'Python Programming', 6);

-- Insert enrollment records
INSERT INTO Enrollments VALUES
(1, 1, 101),
(2, 2, 102),
(3, 3, 101),
(4, 3, 103),
(5, 4, 102),
(6, 5, 103);
-- QUERY 1: Display all students
SELECT * FROM Students;

-- QUERY 2: Find students in Year 1
SELECT *
FROM Students
WHERE year = 1;

-- QUERY 3: Display students alphabetically
SELECT *
FROM Students
ORDER BY name ASC;

-- QUERY 4: Find students enrolled in SQL Foundations
SELECT Students.name
FROM Students
JOIN Enrollments
ON Students.student_id = Enrollments.student_id
JOIN Courses
ON Enrollments.course_id = Courses.course_id
WHERE Courses.course_name = 'SQL Foundations';

-- QUERY 5: Count students in each course
SELECT Courses.course_name,
COUNT(Enrollments.student_id) AS student_count
FROM Courses
LEFT JOIN Enrollments
ON Courses.course_id = Enrollments.course_id
GROUP BY Courses.course_name;

-- QUERY 6: Count total students
SELECT COUNT(*) AS total_students
FROM Students;

-- QUERY 7: Count students in each year
SELECT year, COUNT(*) AS student_count
FROM Students
GROUP BY year
ORDER BY year ASC;

-- QUERY 8: Courses with more than one enrolled student
SELECT Courses.course_name,
COUNT(Enrollments.student_id) AS student_count
FROM Courses
JOIN Enrollments
ON Courses.course_id = Enrollments.course_id
GROUP BY Courses.course_name
HAVING COUNT(Enrollments.student_id) > 1;
-- PROJECT REFLECTION

-- In this project, I learned how to create database tables
-- and insert records using SQL.
-- I practised SELECT, WHERE, ORDER BY, JOIN, COUNT,
-- GROUP BY, HAVING, UPDATE and DELETE.
-- I also learned how primary keys and foreign keys
-- connect related tables.
-- This project helped me understand how databases
-- store and retrieve information.