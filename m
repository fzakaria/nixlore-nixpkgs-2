From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] libdivsufsort: fix cross-compilation
Date: Tue, 01 Aug 2023 15:27:24 +0000
Message-ID: <246588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246588
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue before: malloc not found on architecture

Adding cmake fixed this for me.

make[1]: Entering directory '/build/libdivsufsort-2.0.1/examples'
aarch64-unknown-linux-gnu-gcc -DHAVE_CONFIG_H -I. -I../include     -g -O2 -c suftest.c
/nix/store/p6dlr3skfhxpyphipg2bqnj52999banh-bash-5.2-p15/bin/bash ../libtool --tag=CC   --mode=link aarch64-unknown-linux-gnu-gcc  -g -O2   -o suftest suftest.o ../lib/libdivsufsort.la
libtool: link: aarch64-unknown-linux-gnu-gcc -g -O2 -o suftest suftest.o  ../lib/.libs/libdivsufsort.a
/nix/store/sc1pz0zaqwpai24zh7xx0brjinflmc6v-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: suftest.o: in function `main':
/build/libdivsufsort-2.0.1/examples/suftest.c:128: undefined reference to `rpl_malloc'
/nix/store/sc1pz0zaqwpai24zh7xx0brjinflmc6v-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /build/libdivsufsort-2.0.1/examples/suftest.c:129: undefined reference to `rpl_malloc'
/nix/store/sc1pz0zaqwpai24zh7xx0brjinflmc6v-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: ../lib/.libs/libdivsufsort.a(libdivsufsort_la-divsufsort.o): in function `divsufsort':
/build/libdivsufsort-2.0.1/lib/divsufsort.c:343: undefined reference to `rpl_malloc'
/nix/store/sc1pz0zaqwpai24zh7xx0brjinflmc6v-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /build/libdivsufsort-2.0.1/lib/divsufsort.c:344: undefined reference to `rpl_malloc'
/nix/store/sc1pz0zaqwpai24zh7xx0brjinflmc6v-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: ../lib/.libs/libdivsufsort.a(libdivsufsort_la-divsufsort.o): in function `divbwt':
/build/libdivsufsort-2.0.1/lib/divsufsort.c:371: undefined reference to `rpl_malloc'
/nix/store/sc1pz0zaqwpai24zh7xx0brjinflmc6v-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: ../lib/.libs/libdivsufsort.a(libdivsufsort_la-divsufsort.o):/build/libdivsufsort-2.0.1/lib/divsufsort.c:372: more undefined references to `rpl_malloc' follow
collect2: error: ld returned 1 exit status
make[1]: *** [Makefile:290: suftest] Error 1

## Description of changes

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/246588
base-commit: ce5e4a6ef2e59d89a971bc434ca8ca222b9c7f5e
