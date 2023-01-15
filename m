From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python310Packages.dipy: 1.4.1 -> 1.5.0
Date: Sun, 15 Jan 2023 18:14:04 +0000
Message-ID: <210960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210960
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python310Packages.pydicom: 2.3.0 -> 2.3.1

###### Description of changes

Routine update; unbreaks in python311Packages package set.

Results of `nixpkgs-review`:
```
6 packages marked as broken and skipped:
intensity-normalization python310Packages.intensity-normalization python310Packages.nipype python310Packages.pybids python311Packages.nipype python311Packages.pybids

6 packages failed to build:
expliot python310Packages.nitime python311Packages.nilearn python311Packages.nipy python311Packages.nitime python311Packages.pynetdicom

13 packages built:
python310Packages.dicom2nifti python310Packages.dipy python310Packages.nibabel python310Packages.nilearn python310Packages.nipy python310Packages.nitransforms python310Packages.pydicom python310Packages.pynetdicom python311Packages.dicom2nifti python311Packages.dipy python311Packages.nibabel python311Packages.nitransforms python311Packages.pydicom
```
`nitime` and `expliot` are broken for unrelated reasons (resp. test error and dependency issue) and most of the 3.11-related failures appear to be due to `twisted` failing to build.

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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/210960
base-commit: 79194a913ddb9f95600b7950bede0ddeeffea555
