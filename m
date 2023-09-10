From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib.attrsets.attrsToList: add function
Date: Sun, 10 Sep 2023 20:07:00 +0000
Message-ID: <254452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254452
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

For transforming back between lists and attrsets, it makes sense IMHO to have a quasi-inverse of `builtins.listToAttrs` available as a library function. One example usage of this (precisely an equivalent more verbose function) is https://github.com/NixOS/nixpkgs/blob/38b6f1fcd5340d729f3960b3fc1dfb8e86bd2bf4/nixos/modules/security/acme/default.nix#L32

For example, defining recursive functions and processing elements is easier done on lists with `head` and `tail` than on attribute sets, making it necessary to convert attribute sets and list of nameValuePairs in both directions.

Unfortunately, both functions can only be quasi-inverse as they maintain the elements, but not the ordering of the elements in their list representation. `builtins.listToAttrs` already resorts the input list elements alphabetically according to their name.

### test status

- the lib misc test suite `nix-instantiate --eval --strict lib/tests/misc.nix` passes
- the release tests `nix-build lib/tests/release.nix` fail currently, but this is unrelated to these changes and caused by `lib/fileset/tests.sh`

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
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
GitHub: https://github.com/NixOS/nixpkgs/pull/254452
base-commit: 34ea795b4ba7168607098689ac4728bf697d191b
