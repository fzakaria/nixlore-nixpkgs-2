From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cc-wrapper/setup-hook.sh: remove duplicate flags in NIX_CFLAGS_COMPILE
Date: Sun, 18 Sep 2022 01:22:47 +0000
Message-ID: <191724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191724
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Currently, nix build environments have duplicate flags in `NIX_CFLAGS_COMPILE`. For example, consider the following `shell.nix`:
```
with (import <nixpkgs> {});

mkShell {
    buildInputs = [
      cmake
      gtest
    ];
}
```
which gives us
```
$ echo $NIX_CFLAGS_COMPILE
-frandom-seed=1cxirkw4xs 
-isystem /nix/store/qgifygqcicn2zr9fmaflzqc670d0b4ns-gtest-1.11.0-dev/include 
-isystem /nix/store/qgifygqcicn2zr9fmaflzqc670d0b4ns-gtest-1.11.0-dev/include
```
It is easy to remove this duplication by making `ccWrapper_addCVars` idempotent. After this change, we have
```
$ echo $NIX_CFLAGS_COMPILE
-frandom-seed=1cxirkw4xs 
-isystem /nix/store/qgifygqcicn2zr9fmaflzqc670d0b4ns-gtest-1.11.0-dev/include
```
This is mostly a cosmetic change, and will trigger a rebuild of the entire universe. I did so for the standard environment today and everything works fine. It has been bugging me since I started doing C++ dev on nix, especially for cmake projects with a lot of dependencies where I use `NIX_CFLAGS_COMPILE` to generate a `compile_commands.json`

###### Things done

Make `ccWrapper_addCVars` idempotent.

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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/191724
base-commit: b4fb830c375539ac3cb693544996d6f8d40b705a
