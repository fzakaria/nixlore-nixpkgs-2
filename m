From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.img2pdf: disable tests with Pillow 9
Date: Fri, 04 Feb 2022 12:16:21 +0000
Message-ID: <158111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158111
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`img2pdf` fails to run its tests since the update of Pillow:
```
python3.9-img2pdf> =========================== short test summary info ============================
python3.9-img2pdf> FAILED src/img2pdf_test.py::test_general[animation.gif-internal] - AssertionE...
python3.9-img2pdf> FAILED src/img2pdf_test.py::test_general[animation.gif-pikepdf] - AssertionEr...
python3.9-img2pdf> ERROR src/img2pdf_test.py::test_gif_animation[internal] - TypeError: object i...
python3.9-img2pdf> ERROR src/img2pdf_test.py::test_gif_animation[pikepdf] - TypeError: object is...
```
Now pulling a patch from upstream (https://gitlab.mister-muffin.de/josch/img2pdf/issues/130#issuecomment-586) to disable the tests when using Pillow 9 until a proper fix is available.

###### Things done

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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- paperless-ng

  5 packages built:

- img2pdf (python39Packages.img2pdf)
- ocrmypdf (python39Packages.ocrmypdf)
- pdfarranger
- python310Packages.img2pdf
- python310Packages.ocrmypdf

---
GitHub: https://github.com/NixOS/nixpkgs/pull/158111
base-commit: eee549ab8b36d78bfc1e120f6b38568541bf2450
