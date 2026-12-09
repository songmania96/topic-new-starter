#!/bin/sh
cd "$(dirname "$0")" || exit 1
python3 app.py
status=$?
if [ "$status" -ne 0 ]; then
  printf '\nPython 3.10 이상 설치 여부와 위 오류를 확인하세요. Enter 키로 닫습니다.\n'
  read -r _answer
fi
exit "$status"
