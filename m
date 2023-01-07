From: "boeyms" <boeyms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] Add gnat12 package for x86_64-darwin
Date: Sat, 07 Jan 2023 07:25:05 +0000
Message-ID: <209423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209423
X-GitHub-Login: boeyms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

- Add gnatboot12 package for x86_64-darwin (to bootstrap gnat12 for x86_64-darwin)
- Add x86_64-darwin bintools package with both the clang integrated assembler and the cctools-port assembler to enable gnatboot12 to build gnat12 for x86_64-darwin (see commits for explanation)
- Add gnat12 package for x86_64-darwin

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

###### Test results from nixpkgs-review

- x86_64-darwin
  - 7 packages built:
    bintoolsDualAs gnat gnatboot gnatboot11 gprbuild gprbuild-boot xmlada
  - 21 packages failed to build:
    emacsPackages.ada-mode gnat10 gnat11 gnat6 gnat9 gnatcoll-core gnatcoll-db2ada gnatcoll-gmp gnatcoll-iconv gnatcoll-lzma gnatcoll-omp gnatcoll-postgres gnatcoll-python3 gnatcoll-readline gnatcoll-sql gnatcoll-sqlite gnatcoll-syslog gnatcoll-xref gnatcoll-zlib gnatinspect spark2014
    - _None of the packages that failed to build were previously able to be built on x86_64-darwin_; author's intention is for future PRs to get as many of them to build as possible.
- x86_64-linux
  - 36 packages built:
    coreboot-toolchain.aarch64 coreboot-toolchain.arm coreboot-toolchain.i386 coreboot-toolchain.nds32le coreboot-toolchain.ppc64 coreboot-toolchain.riscv coreboot-toolchain.x64 emacsPackages.ada-mode ghdl ghdl-llvm gnat gnat11 gnatboot gnatboot11 gnatcoll-core gnatcoll-db2ada gnatcoll-gmp gnatcoll-iconv gnatcoll-lzma gnatcoll-omp gnatcoll-postgres gnatcoll-python3 gnatcoll-readline gnatcoll-sql gnatcoll-sqlite gnatcoll-syslog gnatcoll-xref gnatcoll-zlib gnatinspect gprbuild gprbuild-boot python310Packages.myhdl python39Packages.myhdl spark2014 xmlada yosys-ghdl
  - 1 package marked as broken and skipped:
    bintoolsDualAs
    - Package only intended and needed for x86_64-darwin
  - 3 packages failed to build:
   gnat10 gnat6 gnat9
    - _None of the packages that failed to build were able to build before this PR_ (see https://github.com/NixOS/nixpkgs/pull/182414#issuecomment-1204432909 and #201637).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/209423
base-commit: 45ccf597070d2321be4984d2f653e75f5099e4ae
