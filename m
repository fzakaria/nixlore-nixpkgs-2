From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lxqt.pcmanfm-qt: add libexif dependence
Date: Sat, 23 Jul 2022 15:15:39 +0000
Message-ID: <182587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182587
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

`pcmanfm-qt` is failing with the error:
```console
$ pcmanfm-qt
/run/current-system/sw/bin/pcmanfm-qt: error while loading shared libraries: libexif.so.12: cannot open shared object file: No such file or directory

$ readlink -f $(which pcmanfm-qt)
/nix/store/qhsx7s847h6bsgnhkpis83ngk64r448h-pcmanfm-qt-1.1.0/bin/pcmanfm-qt

$ ldd /nix/store/qhsx7s847h6bsgnhkpis83ngk64r448h-pcmanfm-qt-1.1.0/bin/.pcmanfm-qt-wrapped | grep libexif
	libexif.so.12 => not found
	libexif.so.12 => /nix/store/fp8cbnjbc3ny9dnwk3fjkqqz74790dcn-libexif-0.6.24/lib/libexif.so.12 (0x00007fced0db0000)
```
This PR adds an explicit dependence on `libexif`. Probably it was being propagated from some other dependence, and something changed.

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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/182587
base-commit: 7eeaecfaea6f5a76cdd76f6a77f04fbc9bf43556
