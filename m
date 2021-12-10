From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] makeBinaryWrapper fixes for Darwin
Date: Fri, 10 Dec 2021 15:32:21 +0000
Message-ID: <150079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150079
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
See discussion on https://github.com/NixOS/nixpkgs/pull/124556

### TODO:
- [x] Switch from stdenv.cc.cc -> stdenv.cc
- [x] Fix chdir test breaking on darwin due to /tmp being a symlink to /private/tmp
- [x] Make sure OfBorg makeBinaryWrapper tests are not skipped
- [x] Use address sanitizer in tests only due to performance impact and compilation problems
- [x] Make sure tests work on aarch64-darwin and macOS 12 (Monterey)

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

### Future work/Next PRs for makeBinaryWrapper
- Add (sound) static analysis of generated C code
- Print usage notes when makeWrapper is called with 0 or 1 argument(s), since it requires at least 2 arguments.
- Add substitute for `--run COMMAND` from makeWrapper
- Start using binary wrapper for interpreters - so that we no longer need to special for darwin case in makeScriptWriter ( https://github.com/NixOS/nixpkgs/pull/93757)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/150079
base-commit: 4a7d9aa0e44ea00fa0054f06617c0f095090e9e3
