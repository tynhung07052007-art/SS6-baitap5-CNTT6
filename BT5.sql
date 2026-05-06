SELECT 
    r.room_id,
    r.room_name
FROM Rooms r
LEFT JOIN Bookings b 
       ON r.room_id = b.room_id
WHERE b.room_id IS NULL;
-- Hướng khắc phục:
-- Dùng LEFT JOIN + IS NULL để rõ ràng và an toàn hơn
-- Lấy tất cả phòng từ Rooms.
-- LEFT JOIN với Bookings.
-- Chỉ giữ lại những phòng không có bản ghi nào trong Bookings (b.room_id IS NULL).
-- Giải thích
-- LEFT JOIN: giữ tất cả phòng từ bảng Rooms.
-- Nếu phòng có đặt thì sẽ khớp với Bookings.
-- Nếu phòng chưa từng được đặt, b.room_id sẽ là NULL.
-- WHERE b.room_id IS NULL: lọc ra đúng các “Phòng Chết”.