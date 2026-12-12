#!/usr/bin/env bash

set -euo pipefail

read -r -p "Enter principal amount: " principal
read -r -p "Enter annual interest rate (%): " rate
read -r -p "Enter duration (years): " duration

number_re='^([0-9]+([.][0-9]*)?|[.][0-9]+)$'
for value in "$principal" "$rate" "$duration"; do
  if [[ ! $value =~ $number_re ]]; then
    printf 'Error: enter non-negative numeric values only.\n' >&2
    exit 1
  fi
done

awk -v p="$principal" -v r="$rate" -v t="$duration" \
  'BEGIN { printf "Simple interest: %.2f\n", (p * r * t) / 100 }'
