CREATE DATABASE mini_project_ss08;
USE mini_project_ss08;

DROP TABLE IF EXISTS bookings;
DROP TABLE IF EXISTS rooms;
DROP TABLE IF EXISTS guests;

CREATE TABLE guests (
    guest_id INT AUTO_INCREMENT PRIMARY KEY,
    guest_name VARCHAR(100),
    phone VARCHAR(20)
);

CREATE TABLE rooms (
    room_id INT AUTO_INCREMENT PRIMARY KEY,
    room_type VARCHAR(50),
    price_per_day DECIMAL(10,0)
);

CREATE TABLE bookings (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    guest_id INT,
    room_id INT,
    check_in DATE,
    check_out DATE
);

INSERT INTO guests VALUES
(1, 'Nguyễn Văn An', '0901111111'),
(2, 'Trần Thị Bình', '0902222222'),
(3, 'Lê Văn Cường', '0903333333'),
(4, 'Phạm Thị Dung', '0904444444'),
(5, 'Hoàng Văn Em', '0905555555');

INSERT INTO rooms VALUES
(1, 'Standard', 500000),
(2, 'Standard', 500000),
(3, 'Deluxe', 800000),
(4, 'Deluxe', 800000),
(5, 'VIP', 1500000),
(6, 'VIP', 2000000);

INSERT INTO bookings VALUES
(1, 1, 1, '2024-01-10', '2024-01-12'),
(2, 1, 3, '2024-03-05', '2024-03-10'),
(3, 2, 2, '2024-02-01', '2024-02-03'),
(4, 2, 5, '2024-04-15', '2024-04-18'),
(5, 3, 4, '2023-12-20', '2023-12-25'),
(6, 3, 6, '2024-05-01', '2024-05-06'),
(7, 4, 1, '2024-06-10', '2024-06-11');

-- PHẦN I: TRUY VẤN CƠ BẢN

SELECT guest_name, phone FROM guests;
SELECT DISTINCT room_type FROM rooms;

SELECT room_type, price_per_day
FROM rooms
ORDER BY price_per_day;

SELECT * FROM rooms
WHERE price_per_day > 1000000;

SELECT * FROM bookings
WHERE check_in BETWEEN '2024-01-01' AND '2024-12-31';

SELECT room_type, COUNT(*) AS so_luong
FROM rooms
GROUP BY room_type;

-- PHẦN II: TRUY VẤN NÂNG CAO

SELECT guest_name, room_type, check_in
FROM guests, rooms, bookings
WHERE guests.guest_id = bookings.guest_id
AND rooms.room_id = bookings.room_id;

SELECT guest_name, COUNT(*) AS so_lan_dat
FROM guests, bookings
WHERE guests.guest_id = bookings.guest_id
GROUP BY guest_name;

SELECT room_id,
       (check_out - check_in) * price_per_day AS doanh_thu
FROM bookings, rooms
WHERE bookings.room_id = rooms.room_id;

SELECT room_type,
       SUM((check_out - check_in) * price_per_day) AS tong_doanh_thu
FROM bookings, rooms
WHERE bookings.room_id = rooms.room_id
GROUP BY room_type;

SELECT guest_name, COUNT(*) AS so_lan_dat
FROM guests, bookings
WHERE guests.guest_id = bookings.guest_id
GROUP BY guest_name
HAVING COUNT(*) >= 2;

SELECT room_type, COUNT(*) AS so_lan_dat
FROM rooms, bookings
WHERE rooms.room_id = bookings.room_id
GROUP BY room_type
ORDER BY so_lan_dat DESC
LIMIT 1;

-- PHẦN III – TRUY VẤN LỒNG

SELECT * FROM rooms
WHERE price_per_day > (
    SELECT AVG(price_per_day) FROM rooms
);

SELECT * FROM guests
WHERE guest_id NOT IN (
    SELECT guest_id FROM bookings
);

SELECT room_id, COUNT(*) AS so_lan_dat
FROM bookings
GROUP BY room_id
ORDER BY so_lan_dat DESC
LIMIT 1;
