From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libsForQt5.mauiPackages: 2.2.1 -> 2.2.2
Date: Thu, 02 Mar 2023 02:08:19 +0000
Message-ID: <219099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219099
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libsForQt5.mauikit-imagetools` fails to build with
```
/build/mauikit-imagetools-2.2.2/src/code/modules/image2text/src/ocs.cpp: In function 'PIX* qImage2PIX(const QImage&)':
/build/mauikit-imagetools-2.2.2/src/code/modules/image2text/src/ocs.cpp:156:27: error: invalid use of incomplete type 'PIX' {aka 'struct Pix'}
  156 |     l_uint32 *datas = pixs->data;
      |                           ^~
In file included from /nix/store/92jahpf5bhniny3dbq9p0j4k95b70c1r-tesseract-3.05.02/include/tesseract/baseapi.h:34,
                 from /build/mauikit-imagetools-2.2.2/src/code/modules/image2text/src/ocs.cpp:5:
/nix/store/92jahpf5bhniny3dbq9p0j4k95b70c1r-tesseract-3.05.02/include/tesseract/thresholder.h:26:8: note: forward declaration of 'PIX' {aka 'struct Pix'}
   26 | struct Pix;
      |        ^~~
```
###### Description of changes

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
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

cc @milahu

closes https://github.com/NixOS/nixpkgs/pull/214179

---
GitHub: https://github.com/NixOS/nixpkgs/pull/219099
base-commit: 5b04692dc270a50b6bce7dfe175364ac912db254
