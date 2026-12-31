set positional-arguments := true

default:
    @just --list

# Run the pinned Anneal workflow against the sibling monorepo checkout.
verify *args:
    bash verify.sh "$@"

# Check a retained receipt against the current Rust source and selected roots.
check-receipt *args:
    bun check-receipt.ts "$@"

# Compatibility with the monorepo command names.
program-verify *args:
    bash verify.sh "$@"

program-verify-receipt *args:
    bun check-receipt.ts "$@"
