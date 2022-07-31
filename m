From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pip-tools: fix build
Date: Sun, 31 Jul 2022 19:53:38 +0000
Message-ID: <184326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184326
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
Fixes https://github.com/NixOS/nixpkgs/issues/184205

###### Things done
Added the `build` module to deps. The exception thrown by Nix's `build.util.project_wheel_metadata` when the provided directory contains a malformed `setup.py` is `StopIteration` whereas excepted was `BuildBackendException` cf https://github.com/jazzband/pip-tools/blob/86aa4bd044921e43a686e26b569f838c239d8bca/piptools/scripts/compile.py#L427-L432

It could be a version mismatch but it seems like both Nixpkgs and pip-tools' CI use the same version of build (0.8.0) cf
 - nix: https://github.com/NixOS/nixpkgs/blob/c60d5f08da0ee25b9ad5c9da5b1f978d51847b98/pkgs/development/python-modules/build/default.nix
 - pip-tools' CI: https://github.com/jazzband/pip-tools/runs/7527266246?check_suite_focus=true#step:9:15

As a workaround created `fix-setup-py-bad-syntax-detection.patch` which replaces `BuildBackendException` with `StopIteration`.

- Built on platform(s)
  - [ ] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/184326
base-commit: 6a792c2ed8d7c694ebb152170f268c9d8a1e05fc
