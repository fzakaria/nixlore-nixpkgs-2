From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] ipu6 webcam support
Date: Thu, 26 Jan 2023 16:01:18 +0000
Message-ID: <212799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212799
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Playing around with ipu6 stack to get the webcam on my 12th gen laptop going.

The overall versioning of things is pretty odd, so I went off of the latest commits.

- [x] kernel driver `linuxPackages.ipu6-drivers`
  - https://github.com/intel/ipu6-drivers
  - [x] can hopefully reuse the `ivsc-driver` source?
- [x] firmware `ipu6-camera-bin`, `ipu6ep-camera-bin`
  - https://github.com/intel/ipu6-camera-bins
  - top-level attributes for tiger lake (11th gen: `ipu6-camera-bin`) and alder lake (12th gen: `ipu6ep-camera-bin`)
- [x] userspace hal `ipu6-camera-hal`, `ipu6ep-camera-hal`
  - https://github.com/intel/ipu6-camera-ha
- [x] gstreamer plugin `gst_all_1.istreamersrc`
  - https://github.com/intel/icamerasrc/tree/icamerasrc_slim_api
  - [x] fails to build: `gstcamerawfovinterface.h:159:70: error: 'camera_view_rotation_t' has not been declared`
    - https://github.com/intel/ipu6-camera-hal/issues/1
    - not sure if putting it below `gst_all_1` is correct
 - [x] kernel driver `ivsc-driver`
   - https://github.com/intel/ivsc-driver
 - [x] firmware `ivsc-firmare`
   - https://github.com/intel/ivsc-firmware

I still need to understand how to install the individual bits and pieces.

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
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/212799
base-commit: 8422db6f0da1b2e7920f1d0c3be4c2e583a497a1
