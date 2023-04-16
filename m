From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] valgrind: Support NIX_DEBUG_INFO_DIRS
Date: Sun, 16 Apr 2023 19:33:21 +0000
Message-ID: <226517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226517
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This will allow valgrind to obtain line numbers from debug symbols installed using NixOS debug-info module and dwarffs.

Before:
```
==22== Invalid free() / delete / delete[] / realloc()
==22==    at 0x4844F6C: free (in /nix/store/p50fqa6fr8qs85qli3ba41bd4vnjmnnl-valgrind-3.20.0/libexec/valgrind/vgpreload_memcheck-amd64-linux.so)
==22==    by 0x40116A: main (4iv0pwvqkfa866n9vv9xxjbvwwfbhjg0-test.c:7)
==22==  Address 0x5018680 is 0 bytes inside a block of size 5 free'd
==22==    at 0x4844F6C: free (in /nix/store/p50fqa6fr8qs85qli3ba41bd4vnjmnnl-valgrind-3.20.0/libexec/valgrind/vgpreload_memcheck-amd64-linux.so)
==22==    by 0x40115E: main (4iv0pwvqkfa866n9vv9xxjbvwwfbhjg0-test.c:6)
==22==  Block was alloc'd at
==22==    at 0x484279B: malloc (in /nix/store/p50fqa6fr8qs85qli3ba41bd4vnjmnnl-valgrind-3.20.0/libexec/valgrind/vgpreload_memcheck-amd64-linux.so)
==22==    by 0x4B038B8: g_malloc (in /nix/store/pdg7ljsallvykhjwdh8193i2s4p3a4k4-glib-2.76.1/lib/libglib-2.0.so.0.7600.1)
==22==    by 0x40114E: main (4iv0pwvqkfa866n9vv9xxjbvwwfbhjg0-test.c:5)
```
After:
```
==22== Invalid free() / delete / delete[] / realloc()
==22==    at 0x4844F6C: free (in /nix/store/cpdihnwgb0bx7mh9q0h11m2xrl6mzcp1-valgrind-3.20.0/libexec/valgrind/vgpreload_memcheck-amd64-linux.so)
==22==    by 0x40116A: main (4iv0pwvqkfa866n9vv9xxjbvwwfbhjg0-test.c:7)
==22==  Address 0x5018680 is 0 bytes inside a block of size 5 free'd
==22==    at 0x4844F6C: free (in /nix/store/cpdihnwgb0bx7mh9q0h11m2xrl6mzcp1-valgrind-3.20.0/libexec/valgrind/vgpreload_memcheck-amd64-linux.so)
==22==    by 0x40115E: main (4iv0pwvqkfa866n9vv9xxjbvwwfbhjg0-test.c:6)
==22==  Block was alloc'd at
==22==    at 0x484279B: malloc (in /nix/store/cpdihnwgb0bx7mh9q0h11m2xrl6mzcp1-valgrind-3.20.0/libexec/valgrind/vgpreload_memcheck-amd64-linux.so)
==22==    by 0x4B038B8: g_malloc (gmem.c:130)
==22==    by 0x40114E: main (4iv0pwvqkfa866n9vv9xxjbvwwfbhjg0-test.c:5)
```
Example repro
```nix
with import <nixpkgs> { };
with pkgs;

let
  testSrc = writeText "test.c" ''
    #include <glib.h>

    int main(int argc, char const *argv[]) {
        char* foo = g_malloc(5);
        g_free(foo);
        g_free(foo);

        return 0;
    }
  '';
in
runCommand "gdk-pixbuf-loading-test" {
  nativeBuildInputs = [
    pkg-config
    gcc
    valgrind
  ];

  buildInputs = [
    glib
  ];

  env.NIX_DEBUG_INFO_DIRS = pkgs.lib.makeSearchPathOutput "debug" "lib/debug" (with pkgs; [
    glib
  ]);
} ''
  cc -ggdb \
    $(pkg-config --cflags glib-2.0) \
    $(pkg-config --libs glib-2.0) \
    ${testSrc} -o test

  mkdir -p $out
  mv test $out/test

  valgrind --leak-check=full --error-exitcode=1 $out/test
''
```
Previously done for libbacktrace: https://github.com/NixOS/nixpkgs/pull/207611

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/226517
base-commit: 40bbc9ae53d891477fce3529ad29c82ac51e49e5
