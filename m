From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] onnxruntime: fix paths in pkg-config file
Date: Tue, 27 Sep 2022 10:45:36 +0000
Message-ID: <193163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193163
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

The output file `lib/pkgconfig/libonnxruntime.pc` lists wrong paths, which will be checken with the upcomming stageing:
```
prefix=/nix/store/c1ma255mvk5qwkpdrpgzh5sjin7hsdd1-onnxruntime-1.12.1
bindir=${prefix}//nix/store/c1ma255mvk5qwkpdrpgzh5sjin7hsdd1-onnxruntime-1.12.1/bin
mandir=${prefix}//nix/store/c1ma255mvk5qwkpdrpgzh5sjin7hsdd1-onnxruntime-1.12.1/share/man
docdir=${prefix}//nix/store/c1ma255mvk5qwkpdrpgzh5sjin7hsdd1-onnxruntime-1.12.1/share/doc/onnxruntime
libdir=${prefix}//nix/store/c1ma255mvk5qwkpdrpgzh5sjin7hsdd1-onnxruntime-1.12.1/lib
includedir=/nix/store/735694ccshr2b4r9lb7iyqgq6pjrq94z-onnxruntime-1.12.1-dev//nix/store/735694ccshr2b4r9lb7iyqgq6pjrq94z-onnxruntime-1.12.1-dev/include/onnxruntime
...
```
This PR removes the prefix as recommended in #144170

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
GitHub: https://github.com/NixOS/nixpkgs/pull/193163
base-commit: 68770d269df8d7d8c7deba87156f66b0f997c071
