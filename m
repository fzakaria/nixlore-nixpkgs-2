From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.python-lsp-server: fix test issues from 1.5.0 upgrade
Date: Sat, 30 Jul 2022 19:02:30 +0000
Message-ID: <184026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184026
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Fixes issues building `python-lsp-server` since it was bumped to 1.5.0 in #181620 (see hydra build [185438708](https://hydra.nixos.org/build/185438708))

Changes:
* The `test_numpy_completion` test is currently broken - see https://github.com/davidhalter/jedi/issues/1864
* The test flags were moved from setup.cfg to pyproject.toml - see https://github.com/python-lsp/python-lsp-server/pull/207
* A dependency on `whatthepatch` was added for yapf - see https://github.com/python-lsp/python-lsp-server/pull/136

The package `python3Packages.spyder` (which depends on this package) is still failing due to the `python3Packages.qdarkstyle` update, but that's unrelated to this PR (I might open another PR to fix that one, but I don't personally use it, unlike this one)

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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

###### nixpkgs-review

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- spyder (python310Packages.spyder)
- python39Packages.spyder

  14 packages built:

- python310Packages.pyls-flake8
- python310Packages.pyls-isort
- python310Packages.pyls-spyder
- python310Packages.pylsp-mypy
- python310Packages.python-lsp-black
- python310Packages.python-lsp-server
- python310Packages.whatthepatch
- python39Packages.pyls-flake8
- python39Packages.pyls-isort
- python39Packages.pyls-spyder
- python39Packages.pylsp-mypy
- python39Packages.python-lsp-black
- python39Packages.python-lsp-server
- python39Packages.whatthepatch

---
GitHub: https://github.com/NixOS/nixpkgs/pull/184026
base-commit: 3242a9cab41300ea5924e6e82c7a6fcdb37850d3
