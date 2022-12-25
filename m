From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] lilypond, lilypond-unstable: bump version, add passthru.updateScript
Date: Sun, 25 Dec 2022 20:23:05 +0000
Message-ID: <207727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207727
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

##### passthru.updateScript
The update script can be run by
```
nix-shell ./maintainers/scripts/update.nix --argstr package lilypond --argstr commit true
nix-shell ./maintainers/scripts/update.nix --argstr package lilypond-unstable --argstr commit true
```
to auto update and commit the two packages.

##### lilypond
Changelog: https://gitlab.com/lilypond/lilypond/-/releases/v2.24.0
Diff: https://gitlab.com/lilypond/lilypond/-/compare/v2.22.2...v2.24.0

Currently `lilypond` won't build without `bdw-gc`:
```
configure: error: Package requirements (bdw-gc) were not met:
No package 'bdw-gc' found
```
It also won't build with `guile = guile_1_8`:
```
ERROR: Please install required programs:  guile-devel >= 2.2
```
I also added `texlive.fontinst` and `rsync` to `buildInputs`:
```
WARNING: Please consider installing optional programs or files:
extractpdfmark (Using GhostScript >= 9.20 together with extractpdfmark can significantly reduce the size of the final PDF files.)
fontinst CTAN package (texlive-fontinst or texlive-font-utils)
rsync
```
It might worth considering to init `extractpdfmark` in a separate PR, but it will take some effort.

##### lilypond-unstable
Changelog: https://gitlab.com/lilypond/lilypond/-/releases/v2.25.0
Diff: https://gitlab.com/lilypond/lilypond/-/compare/v2.23.12...v2.25.0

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
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/207727
base-commit: cf7519e5c8def8aaf944993b8c70bdf55435d176
