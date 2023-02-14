From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] python3Packages.gdtoolkit: Use lark_0_8_0 (split from python3Packages.lark) and enable tests
Date: Tue, 14 Feb 2023 16:07:12 +0000
Message-ID: <216329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216329
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Based on my findings in https://github.com/NixOS/nixpkgs/pull/216280#issuecomment-1429521866 (gdtoolkit is broken with lark 1.1.5):
* ~~Split `python3Packages.lark` into `python3Packages.lark_0_8_0` and `python3Packages.lark_1_1_5` (`python3Packages.lark` points to `python3Packages.lark_1_1_5`)~~
* ~~Use `python3Packages.lark_0_8_0` for `python3Packages.gdtoolkit`~~

Edit: I've edited the PR based on https://github.com/NixOS/nixpkgs/pull/216329#issuecomment-1430165592:
* Move `gdtoolkit` from `pkgs/development/python-modules` to `pkgs/development/tools/gdtoolkit` (also, remove gdtoolkit from `pkgs/top-level/python-packages.nix` and add it to `pkgs/top-level/all-packages.nix`)
* Run gdtoolkit tests

PR is based on #216280.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/216329
base-commit: 0621648513a20d6e6a3be974f396c0cebc1cb48d
