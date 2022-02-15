From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rates: 0.5.0 -> 0.6.0
Date: Tue, 15 Feb 2022 10:46:26 +0000
Message-ID: <160080.c1040123301@nixpkgs.nixlore.dev>
In-Reply-To: <160080@nixpkgs.nixlore.dev>
References: <160080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160080#issuecomment-1040123301
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packaging works but the program itself doesn't seem very robust
```
$ nix-env --option system x86_64-linux -f /home/teto/.cache/nixpkgs-review/pr-160080/nixpkgs -qaP --xml --out-path --show-trace --meta
1 package updated:
rates (0.5.0 → 0.6.0)

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/teto/.cache/nixpkgs-review/pr-160080/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/160080

1 package built:
rates

$ nix-shell /home/teto/.cache/nixpkgs-review/pr-160080/shell.nix
.cache/nixpkgs-review/pr-160080 via ❄️  IMPURE (review-shell) 
(ins)➜ results/rates/bin/rates 
thread 'main' panicked at 'At least one argument to convert from is required', src/main.rs:217:9
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
.cache/nixpkgs-review/pr-160080 via ❄️  IMPURE (review-shell) 
(ins)❯ results/rates/bin/rates -h
rates 0.6.0
Get financial data in your terminal

USAGE:
    rates [FLAGS] [ARGS]

FLAGS:
    -f, --force           Forcefully update currency data
    -h, --help            Prints help information
    -F, --noformatting    Do not format the result
    -s, --short           Show only the result
    -t, --trim            Trim the digits after decimal point, if any
    -V, --version         Prints version information

ARGS:
    <arg1>    (Optional) Amount
    <arg2>    Currency to convert from
    <arg3>    (Optional) "to"
    <arg4>    Currency to convert to. Defaults to EUR if not provided
.cache/nixpkgs-review/pr-160080 via ❄️  IMPURE (review-shell) 
(ins)➜ results/rates/bin/rates 400 dollars
thread 'main' panicked at 'The currency symbol "DOLLARS" is incorrect or not available.', src/main.rs:54:9
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
.cache/nixpkgs-review/pr-160080 via ❄️  IMPURE (review-shell) 
(ins)❯ results/rates/bin/rates 400 $
thread 'main' panicked at 'The currency symbol "$" is incorrect or not available.', src/main.rs:54:9
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
.cache/nixpkgs-review/pr-160080 via ❄️  IMPURE (review-shell) 
(ins)❯ results/rates/bin/rates 400 $
```
