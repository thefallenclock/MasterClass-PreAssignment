CREATE DATABASE PreAssignment;
USE PreAssignment;

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Gender VARCHAR(10),
    DOB DATE,
    Email VARCHAR(100),
    Phone VARCHAR(15),
    Address VARCHAR(200),
    City VARCHAR(50),
    State VARCHAR(50),
    Percentage DECIMAL(5,2)
);
INSERT INTO Students VALUES
(101,'Rahul','Sharma','Male','2006-05-10','rahul@gmail.com','9876543210','MG Road','Agra','UP',91.2),
(102,'Priya','Verma','Female','2005-11-21','priya@gmail.com','9876543211','Civil Lines','Delhi','Delhi',88.4),
(103,'Amit','Singh','Male','2006-02-14','amit@gmail.com','9876543212','Raj Nagar','Ghaziabad','UP',79.5),
(104,'Neha','Gupta','Female','2005-09-17','neha@gmail.com','9876543213','Shastri Nagar','Kanpur','UP',94.8),
(105,'Arjun','Yadav','Male','2006-07-28','arjun@gmail.com','9876543214','Sector 15','Noida','UP',86.6),
(106,'Sneha','Jain','Female','2005-12-08','sneha@gmail.com','9876543215','Laxmi Nagar','Delhi','Delhi',82.3),
(107,'Rohan','Mehta','Male','2006-04-19','rohan@gmail.com','9876543216','Indirapuram','Ghaziabad','UP',90.1),
(108,'Kavya','Mishra','Female','2006-06-01','kavya@gmail.com','9876543217','Hazratganj','Lucknow','UP',87.5);

CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100),
    TotalSeats INT,
    TuitionFee DECIMAL(10,2)
);
INSERT INTO Departments VALUES
(1,'Computer Science',120,150000),
(2,'Information Technology',90,140000),
(3,'Mechanical Engineering',100,130000),
(4,'Civil Engineering',80,120000),
(5,'Electrical Engineering',90,125000);

CREATE TABLE Applications (
    ApplicationID INT PRIMARY KEY,
    StudentID INT,
    DepartmentID INT,
    ApplicationDate DATE,
    AdmissionStatus VARCHAR(20),
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);
INSERT INTO Applications VALUES
(1001,101,1,'2025-06-05','Approved'),
(1002,102,2,'2025-06-06','Pending'),
(1003,103,3,'2025-06-07','Rejected'),
(1004,104,1,'2025-06-08','Approved'),
(1005,105,2,'2025-06-09','Approved'),
(1006,106,4,'2025-06-10','Pending'),
(1007,107,1,'2025-06-11','Approved'),
(1008,108,5,'2025-06-12','Approved');

CREATE TABLE Documents (
    DocumentID INT PRIMARY KEY,
    StudentID INT,
    DocumentName VARCHAR(100),
    VerificationStatus VARCHAR(20),
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID)
);
INSERT INTO Documents VALUES
(1,101,'10th Marksheet','Verified'),
(2,102,'12th Marksheet','Pending'),
(3,103,'Transfer Certificate','Verified'),
(4,104,'Migration Certificate','Verified'),
(5,105,'Income Certificate','Pending'),
(6,106,'10th Marksheet','Verified'),
(7,107,'12th Marksheet','Verified'),
(8,108,'Transfer Certificate','Verified');

CREATE TABLE FeePayments (
    PaymentID INT PRIMARY KEY,
    StudentID INT,
    AmountPaid DECIMAL(10,2),
    PaymentDate DATE,
    PaymentMode VARCHAR(30),
    PaymentStatus VARCHAR(20),
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID)
);
INSERT INTO FeePayments VALUES
(201,101,150000,'2025-06-15','UPI','Completed'),
(202,102,50000,'2025-06-16','Net Banking','Pending'),
(203,103,0,'2025-06-17','Cash','Not Paid'),
(204,104,150000,'2025-06-18','Card','Completed'),
(205,105,140000,'2025-06-18','UPI','Completed'),
(206,106,60000,'2025-06-19','Cash','Pending'),
(207,107,150000,'2025-06-20','Net Banking','Completed'),
(208,108,125000,'2025-06-21','Card','Completed');

/*
Question 1: Display the student's full name, department name, and admission status of all
students who have applied for admission.
*/
SELECT 
	CONCAT(s.FirstName,' ',s.LastName) AS fullname,
    d.DepartmentName AS departmentName,
    a.AdmissionStatus AS AdmissionStatus
FROM students s
JOIN applications a
ON s.StudentID = a.StudentID
JOIN departments d
ON a.DepartmentID = d.DepartmentID;

/*
Question 2: Display the student's full name, application date, and department name for every
admission application.
*/
SELECT 
	CONCAT(s.FirstName,' ',s.LastName) AS fullname,
    a.ApplicationDate AS applicationDate,
    d.DepartmentName AS departmentName
FROM students s
JOIN applications a
ON s.StudentID = a.StudentID
JOIN departments d
ON a.DepartmentID = d.DepartmentID;

/*
Question 3: Display the student's full name, payment amount, payment mode, and payment
status.
*/
SELECT
	CONCAT(s.FirstName,' ',s.LastName) AS fullname,
    fp.AmountPaid AS PaymentAmount,
    fp.PaymentMode AS PaymentMode,
    fp.PaymentStatus AS PaymentStatus
FROM students s
JOIN feepayments fp
ON s.StudentID = fp.StudentID;

/*
Question 4: Display the student's full name, document name, and verification status.
*/
SELECT
	CONCAT(s.FirstName,' ',s.LastName) AS fullname,
    doc.DocumentName AS DocumentName,
    doc.VerificationStatus AS VerificationStatus
FROM students s
JOIN documents doc
ON s.StudentID = doc.StudentID;

/*
Question 5: Display the following details for every application:
● Student Name
● Department Name
● Admission Status
● Application Date
*/
SELECT
	CONCAT(s.FirstName,' ',s.LastName) AS StudentName,
    d.DepartmentName AS DepartmentName,
    a.AdmissionStatus AS AdmissionStatus,
    a.ApplicationDate AS ApplicationDate
FROM students s
JOIN applications a
ON s.StudentID = a.StudentID
JOIN departments d
ON a.DepartmentID = d.DepartmentID;

/*
Question 6: Display the following information:
● Student Name
● Department Name
● Tuition Fee
● Amount Paid
*/
SELECT
	CONCAT(s.FirstName,' ',s.LastName) AS StudentName,
    d.DepartmentName AS DepartmentName,
    d.TuitionFee AS TuitionFee,
    fp.AmountPaid AS AmountPaid
FROM students s
JOIN  feepayments fp
ON fp.StudentID = s.StudentID
JOIN applications a
ON fp.StudentID = a.StudentID
JOIN departments d
ON a.DepartmentID = d.DepartmentID;

/*
Question 7: Display the names of students whose admission status is 'Approved', along with their
department names.
*/
SELECT 
	CONCAT(s.FirstName,' ',s.LastName) AS StudentName,
	d.departmentName AS department
FROM students s
JOIN applications a
ON s.StudentID = a.StudentID
JOIN departments d
ON a.DepartmentID = d.DepartmentID
WHERE AdmissionStatus = 'Approved';

/*
Question 8: Display the following details:
● Student Name
● Department Name
● Payment Status
● Payment Mode
*/
SELECT
	CONCAT(s.FirstName,' ',s.LastName) AS StudentName,
    d.DepartmentName AS DepartmentName,
    fp.PaymentStatus AS PaymentStatus,
    fp.PaymentMode AS PaymentMode
FROM students s
JOIN feepayments fp
ON s.StudentID = fp.StudentID
JOIN applications a
ON a.StudentID = s.StudentID
JOIN departments d
ON d.DepartmentID = a.DepartmentID;

/*
Question 9: Display the following details for every student:
● Student Name
● Department Name
● Document Verification Status
● Admission Status
*/
SELECT
	CONCAT(s.FirstName,' ',s.LastName) AS StudentName,
    d.DepartmentName AS DepartmentName,
    doc.VerificationStatus AS VerificationStatus,
    a.AdmissionStatus AS AdmissionStatus
FROM students s
JOIN applications a
ON s.StudentID = a.StudentID
JOIN departments d
ON d.DepartmentID = a.DepartmentID
JOIN documents doc
ON s.StudentID = doc.StudentID;

/*
Question 10: Display the following details:
● Student Name
● Department Name
● Admission Status
● Payment Status
● Verification Status
*/
SELECT
	CONCAT(s.FirstName,' ',s.LastName) AS StudentName,
    d.DepartmentName AS DepartmentName,
    a.AdmissionStatus AS AdmissionStatus,
    fp.PaymentStatus AS PaymentStatus,
    doc.VerificationStatus AS VerificationStatus    
FROM students s
JOIN applications a
ON s.StudentID = a.StudentID
JOIN departments d
ON d.DepartmentID = a.DepartmentID
JOIN documents doc
ON s.StudentID = doc.StudentID
JOIN feepayments fp
ON s.StudentID = fp.StudentID;



