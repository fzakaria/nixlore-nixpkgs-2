From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] protobuf: introduce new upstream versioning scheme
Date: Sun, 01 Oct 2023 13:55:57 +0000
Message-ID: <258409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258409
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

* python310Packages.protobuf3: use dedicated package definition
  `python310Packages.protobuf3` is a legacy package with original versioning scheme. It's easier to mantain such a legacy dedicated package definition.
* protobuf_{21,23,24}: init at 21.12, 23.4, 24.3
  protobuf3_{21,23,24} will be kept as-is for compatibility. There will no new packages with `protobuf3_` prefix. When they become outdated we can remove them.
  To avoid massive rebuilds, protobuf is kept to pointing to `protobuf3_24` right now.  A follow-up PR will use `protobuf_24`.
  Future versions of protobuf will use the `protobuf_<majar version>` pattern.
* python310Packages.protobuf: use pkgs.protobuf_24
  * Refactor `pkgs/development/python-modules/protobuf/default.nix` to use new versioning scheme.
  * Pin protobuf to new `protobuf_24` package
    protobuf still points to `protobuf3_24`. A follow-up PR will undo this action with protobuf pointing to `protobuf_24`.

On master for testing, will go to staging when ready.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/258409
base-commit: aca616eec24900694a6105e4066e62f32b311fc8
