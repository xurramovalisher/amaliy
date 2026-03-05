# hello() {
#     ism=${1:-mehmon}
#     echo "Salom, $ism"
# }

# hello Mustafo
# hello          


# sum() {
#     natija=$(( $1 + $2 ))
#     echo $natija
# }

# sum 5 7   
# sum 10 25  


# check_file() {
#     file_name=$1

#     if [ -f "$file_name" ]; then
#         echo "INFO: File mavjud"
#     else
#         echo "ERROR: File topilmadi"
#     fi
# }

# check_file "test.txt"


# log() {
#     level=$1
#     message=$2

#     echo "[$level] $message"
# }

# log INFO "Server ishga tushdi"
# log ERROR "Disk to'ldi"
# log DEBUG "Foydalanuvchi tizimga kirdi"


# repeat() {

#     n=$1

#     for (( i=1; i<=n; i++ ))
#     do
#         echo $i
#     done
# }

# repeat 5


# check_disk() {

#     usage=$(df -h / | grep -w '/' | awk '{print $5}' | tr -d '%')

#     if [ "$usage" -gt 80 ]; then
#         echo "WARNING: Disk to'lib boryapti! Bandlik: $usage%"
#     else
#         echo "INFO: Disk holati yaxshi. Bandlik: $usage%"
#     fi
# }

# check_disk


# check_user() {
#     username=$1

#     if grep -q "^$username:" /etc/passwd; then
#         echo "User mavjud"
#     else
#         echo "User yo‘q"
#     fi
# }

# check_user root
# check_user nomi_yoq_user


# backup() {
#     original_file=$1

#     if [ -f "$original_file" ]; then
#         cp "$original_file" "$original_file.bak"
#         echo "INFO: Backup yaratildi: $original_file.bak"
#     else
#         echo "ERROR: '$original_file' topilmadi, nusxa olib bo'lmadi."
#     fi
# }

# backup test.txt


# check_service() {
#     service_name=$1

#     if systemctl is-active --quiet "$service_name"; then
#         echo "Service ishlayapti"
#     else
#         echo "Service to‘xtagan"
#     fi
# }

# check_service nginx
# check_service ssh


# say_hello() {
#     read -p "Ismingizni kiriting: " ism
#     echo "Salom, ${ism:-mehmon}"
# }

# check_file_exists() {
#     read -p "Fayl nomini kiriting: " filename
#     if [ -f "$filename" ]; then
#         echo "INFO: File mavjud"
#     else
#         echo "ERROR: File topilmadi"
#     fi
# }

# while true; do
#     echo "--- MENYU ---"
#     echo "1 - Salomlashish"
#     echo "2 - File tekshirish"
#     echo "3 - Exit"
    

#     read -p "Tanlang [1-3]: " choice

#     case $choice in
#         1)
#             say_hello
#             ;;
#         2)
#             check_file_exists
#             ;;
#         3)
#             echo "Dastur tugatildi. Xayr!"
#             break # Siklni to'xtatish
#             ;;
#         *)
#             echo "Noma'lum tanlov! Qaytadan urinib ko'ring."
#             ;;
#     esac
#     echo "" # Chiroyli ko'rinish uchun bo'sh joy
# done