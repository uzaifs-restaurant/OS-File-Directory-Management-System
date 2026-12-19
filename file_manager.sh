#!/bin/bash

# File and Directory Management System
# Operating Systems Semester Project

WORK_DIR="$HOME/OS_File_Manager"
mkdir -p "$WORK_DIR"
cd "$WORK_DIR" || exit 1

pause() {
    echo
    read -rp "Press Enter to continue..." _
}

create_directory() {
    read -rp "Enter directory name: " dirname
    if [[ -z "$dirname" ]]; then
        echo "Directory name cannot be empty."
    elif mkdir -p -- "$dirname"; then
        echo "Directory created successfully."
    else
        echo "Unable to create directory."
    fi
    pause
}

list_items() {
    echo
    echo "Files and directories in: $PWD"
    ls -lah
    pause
}

create_file() {
    read -rp "Enter file name: " filename
    if [[ -z "$filename" ]]; then
        echo "File name cannot be empty."
    elif [[ -e "$filename" ]]; then
        echo "A file or directory with that name already exists."
    elif touch -- "$filename"; then
        echo "File created successfully."
    else
        echo "Unable to create file."
    fi
    pause
}

read_file() {
    read -rp "Enter file name to display: " filename
    if [[ -f "$filename" ]]; then
        echo
        cat -- "$filename"
    else
        echo "File not found."
    fi
    pause
}

copy_file() {
    read -rp "Enter source file: " source
    read -rp "Enter destination path: " destination
    if [[ -f "$source" ]]; then
        if cp -i -- "$source" "$destination"; then
            echo "Copy operation completed."
        else
            echo "Copy operation failed."
        fi
    else
        echo "Source file not found."
    fi
    pause
}

move_file() {
    read -rp "Enter source file: " source
    read -rp "Enter destination path: " destination
    if [[ -e "$source" ]]; then
        if mv -i -- "$source" "$destination"; then
            echo "Move operation completed."
        else
            echo "Move operation failed."
        fi
    else
        echo "Source not found."
    fi
    pause
}

rename_file() {
    read -rp "Enter current file name: " oldname
    read -rp "Enter new file name: " newname
    if [[ -f "$oldname" ]]; then
        if mv -i -- "$oldname" "$newname"; then
            echo "File renamed successfully."
        else
            echo "Rename operation failed."
        fi
    else
        echo "File not found."
    fi
    pause
}

delete_file() {
    read -rp "Enter file name to delete: " filename
    if [[ -f "$filename" ]]; then
        read -rp "Are you sure you want to delete '$filename'? (y/n): " confirm
        if [[ "$confirm" == "y" || "$confirm" == "Y" ]]; then
            if rm -i -- "$filename"; then
                echo "Delete operation completed."
            else
                echo "Delete operation failed."
            fi
        else
            echo "Deletion cancelled."
        fi
    else
        echo "File not found."
    fi
    pause
}

delete_directory() {
    read -rp "Enter empty directory name to delete: " dirname
    if [[ -d "$dirname" ]]; then
        if rmdir -- "$dirname"; then
            echo "Empty directory deleted successfully."
        else
            echo "Directory is not empty or could not be deleted."
        fi
    else
        echo "Directory not found."
    fi
    pause
}

search_file() {
    read -rp "Enter file name to search: " filename
    echo
    find "$WORK_DIR" -type f -name "$filename" -print
    pause
}

while true; do
    clear
    echo "=============================================="
    echo "       FILE AND DIRECTORY MANAGEMENT"
    echo "=============================================="
    echo "Working directory: $WORK_DIR"
    echo
    echo "1. Create directory"
    echo "2. List files and directories"
    echo "3. Create empty file"
    echo "4. Display file contents"
    echo "5. Copy file"
    echo "6. Move file"
    echo "7. Rename file"
    echo "8. Delete file"
    echo "9. Delete empty directory"
    echo "10. Search file"
    echo "0. Exit"
    echo "=============================================="
    read -rp "Enter your choice: " choice

    case "$choice" in
        1) create_directory ;;
        2) list_items ;;
        3) create_file ;;
        4) read_file ;;
        5) copy_file ;;
        6) move_file ;;
        7) rename_file ;;
        8) delete_file ;;
        9) delete_directory ;;
        10) search_file ;;
        0) echo "Thank you for using the File Manager."; exit 0 ;;
        *) echo "Invalid choice. Please try again."; pause ;;
    esac
done
