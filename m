From: "voughtdq" <voughtdq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] freeswitch: required inputs and native build inputs
Date: Sun, 13 Aug 2023 05:28:35 +0000
Message-ID: <248834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248834
X-GitHub-Login: voughtdq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

 * Add an additional argument - `nativeInputs` - to the `mk` function in `./modules.nix` to allow the inclusion of native inputs that need to be added to the `nativeBuildInputs` attribute [c2f032b](https://github.com/NixOS/nixpkgs/commit/c2f032bc5ee16e73ae36aea77c43c55f5386cbdb)
 * Include missing dependencies so that `applications.curl` and `applications.spandsp` are not required to successfully build [9148195](https://github.com/NixOS/nixpkgs/commit/9148195b9e892d140a734e6c37859c74b946330b)
* Add `erlang` package to the `nativeInputs` argument of `mk` for `event_handlers.erlang_event` and `event_handlers.kazoo` so that they are properly built when included in the `modules` attribute (please note: the package *will* still compile without these changes, but observing the logs will indicate that erlang-dependent modules will not be built because erlang was not included, therefore this change is required to properly build kazoo and erlang_event) [7aea113](https://github.com/NixOS/nixpkgs/commit/7aea1136eedaab5a7f614dfb32af34b2c6dff0eb)

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/248834
base-commit: 100a1550b0e7a64b960c625b656f9229bdef5f87
