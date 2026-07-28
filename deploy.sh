#!/bin/bash
# Запускать из папки otp-neo (там, где уже сделан git init/remote add один раз).
# Использование: ./deploy.sh "необязательное сообщение коммита"

set -e

MSG="${1:-Update prototype}"

git add .
git commit -m "$MSG" || echo "Нечего коммитить — файлы не изменились."
git push

echo ""
echo "Готово. Через 30-60 секунд обновится:"
echo "  https://solodovnikoff-dev.github.io/otp-neo/dark/"
echo "  https://solodovnikoff-dev.github.io/otp-neo/light/"
