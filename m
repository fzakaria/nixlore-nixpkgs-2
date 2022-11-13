From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] python310Packages.pylint: 2.14.5 -> 2.15.5
Date: Sun, 13 Nov 2022 21:02:56 +0000
Message-ID: <201080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201080
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

https://github.com/PyCQA/pylint/releases/tag/v2.15.5
https://github.com/PyCQA/pylint/releases/tag/v2.15.4
https://github.com/PyCQA/pylint/releases/tag/v2.15.3
https://github.com/PyCQA/pylint/releases/tag/v2.15.2
https://github.com/PyCQA/pylint/releases/tag/v2.15.1
https://github.com/PyCQA/pylint/releases/tag/v2.15.0

and

https://github.com/PyCQA/astroid/releases/tag/v2.12.12
https://github.com/PyCQA/astroid/releases/tag/v2.12.11
https://github.com/PyCQA/astroid/releases/tag/v2.12.10
https://github.com/PyCQA/astroid/releases/tag/v2.12.9
https://github.com/PyCQA/astroid/releases/tag/v2.12.8
https://github.com/PyCQA/astroid/releases/tag/v2.12.7
https://github.com/PyCQA/astroid/releases/tag/v2.12.6
https://github.com/PyCQA/astroid/releases/tag/v2.12.5
https://github.com/PyCQA/astroid/releases/tag/v2.12.4
https://github.com/PyCQA/astroid/releases/tag/v2.12.3
https://github.com/PyCQA/astroid/releases/tag/v2.12.2
https://github.com/PyCQA/astroid/releases/tag/v2.12.1
https://github.com/PyCQA/astroid/releases/tag/v2.12.0

Additional notes regarding the Z3/deal-solver change:

Had a conversation on Matrix that the `propagatedInputs` on the Z3 derivation are not automatically carried along even after wrapping `z3.python` within `toPythonModule`. For now, I've updated the derivations to pass them through and use them explicitly, but if this is ever changed to work automatically, this can be cleaned up.

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/201080
base-commit: feb86eb7b84e7effd3f04d36f95dcdc42739e31c
