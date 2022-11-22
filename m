From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] linuxPackages.nvidia_x11: 515.86.01, 470.161.03, 390.157
Date: Tue, 22 Nov 2022 20:57:57 +0000
Message-ID: <202417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202417
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

~Currently a draft since NVIDIA hasn't published the `nvidia-settings` and `nvidia-persistenced` updates.~

- Release highlights since 515.76: `nvidia_x11_production`
  - Added support for the following GPUs:
    - GeForce RTX 3050 OEM
    - GeForce RTX 3050
    - GeForce RTX 3070 Ti Laptop GPU
    - GeForce RTX 3080 Ti Laptop GPU
    - GeForce RTX 3090 Ti
    - RTX A500 Laptop GPU
    - RTX A1000 Embedded GPU
    - RTX A2000 Embedded GPU
    - RTX A1000 Laptop GPU
    - RTX A2000 8GB Laptop GPU
    - RTX A3000 12GB Laptop GPU
    - RTX A4500 Embedded GPU
    - RTX A4500 Laptop GPU
    - RTX A5500 Laptop GPU
    - T550 Laptop GPU
    - NVIDIA GeForce MX550
    - NVIDIA GeForce MX570
    - NVIDIA GeForce RTX 2050
    - NVIDIA PG509-210
  - Updated the nvidia-settings control panel to correctly limit the allowed values for GPUTargetFanSpeed to match the existing valid fan speed ranges for supported NVIDIA GPUs. The valid ranges are 30%-100% for Ampere or newer GPUs, and 1%-100% for older GPUs.
  - Fixed a regression in 515.76 that caused blank screens and hangs when starting an X server on RTX 30 series GPUs in some configurations where the boot display is connected via HDMI.
  - Fixed a bug where Marvel’s Spider-Man Remastered would sometimes crash with Xid 13 errors on Turing and later.
- Release highlights since 470.141.03: `nvidia_x11_legacy470`
  - Fixed a bug that caused the Xorg server to crash if an NvFBC capture session is started while video memory is full.
  - Improved performance on GPUs which are experiencing a high number of correctable ECC memory errors.
- `nvidia_x11_legacy390` has no release notes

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
GitHub: https://github.com/NixOS/nixpkgs/pull/202417
base-commit: d006b71f1e0074323d12b2c7d3a54d7d44c5cdc2
