From: "GeopJr" <GeopJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/21] crystal: 1.2 -> 1.7
Date: Wed, 12 Oct 2022 01:08:48 +0000
Message-ID: <195606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195606
X-GitHub-Login: GeopJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

[Changelog](https://github.com/crystal-lang/crystal/blob/master/CHANGELOG.md?plain=1#L1-L965)

This is a copy of https://github.com/NixOS/nixpkgs/pull/173928 but for `1.2 -> 1.6` with some additional changes.

Changes:

- `libffi` is needed now
- No need to fetch https://github.com/crystal-lang/crystal/pull/11399 as it's merged
- Sets `TMPDIR=$TMP` (used in runtime for `Dir.tempdir`)
- One of the errors https://github.com/NixOS/nixpkgs/pull/173928 faced was due to running the tests (and building the compiler) in release mode [which is (probably) not needed](https://github.com/crystal-lang/crystal/issues/12592#issuecomment-1275389912)
- The other error it faces doesn't seem to occur on 1.5, 1.6
- Disabled `aarch64-linux` as 1.5 is [not yet available](https://dev.alpinelinux.org/archive/crystal/)

Not sure if this should have been a review instead to the original draft but it targets different versions.

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [X] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/195606
base-commit: 35f1f865c03671a4f75a6996000f03ac3dc3e472
