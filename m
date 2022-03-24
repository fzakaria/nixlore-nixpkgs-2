From: "albertgoncalves" <albertgoncalves@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs `clang` does not seem to support `-Wformat` errors
Date: Thu, 24 Mar 2022 21:59:40 +0000
Message-ID: <165704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165704
X-GitHub-Login: albertgoncalves
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a difference in warning/error behavior when compiling identical programs with `clang` and `clang++` when installed via a `nix` shell environment.

Considering a small `.c` program:
```c
#include <stdio.h>

int main(void) {
    printf("%hd\n", 1.0f);
    return 0;
}
```
I would expect to see some kind of warning or error thrown due to the incorrect string formatting (`%hd` instead of `%f`).

If I enter into an environment with `llvm_14` via:
```nix
with import <nixpkgs> {};
mkShell.override { stdenv = llvmPackages_14.stdenv; } {
    buildInputs = [
    ];
    shellHook = ''
    '';
}
```
```bash
$ nix-shell
```
Compiling this program with `clang` (on `linux`) yields no warnings or errors:
```bash
$ which clang
/nix/store/qfa5jcmmz8iv43x72z3vlvyxj3l08f98-clang-wrapper-14.0.0-rc4/bin/clang
```
```bash
$ clang -O1 -Werror -Wall -Wformat "-std=c11" -o "main_c" "main.c"
```
Yet, compiling with `clang++` does produce an error:
```bash
$ which clang++
/nix/store/qfa5jcmmz8iv43x72z3vlvyxj3l08f98-clang-wrapper-14.0.0-rc4/bin/clang++
```
```bash
$ cp main.c main.cpp
$ clang++ -O1 -Werror -Wall -Wformat "-std=c++11" -o "main_cpp" "main.cpp"
```
```
main.cpp:4:21: error: format specifies type 'short' but the argument has type 'float' [-Werror,-Wformat]
    printf("%hd\n", 1.0f);
            ~~~     ^~~~
            %f
1 error generated.
```
When attempting the same comparison with a locally installed version of `clang` (not via `nix`), `clang` succeeded in producing an error here. Is this a bug in the `nix packages` version of `clang`? I had originally noticed this behavior 2-3 years ago, chalked it up as a bug and figured it would be resolved down the line. Anyone have any insight what's going on here?

---
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-142-generic, Ubuntu, 16.04.7 LTS (Xenial Xerus)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(albert): `"nixpkgs-22.05pre360843.3eb07eeafb5"`
 - nixpkgs: `/home/albert/.nix-defexpr/channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/165704
