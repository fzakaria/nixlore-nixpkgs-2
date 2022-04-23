From: "deinferno" <deinferno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/vmware-host: init at 16.2.3
Date: Sat, 23 Apr 2022 16:20:34 +0000
Message-ID: <169966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169966
X-GitHub-Login: deinferno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This PR adds packages and modules needed for [VMware Player](https://www.vmware.com/products/workstation-player.html) and it's extension [VMware Workstation](https://www.vmware.com/products/workstation-pro.html) to work. It should close issues #142553 and #56814.

I used [simonkampe](https://github.com/simonkampe)'s [branch](https://github.com/simonkampe/nixpkgs/tree/submit/vmware-player) and [chrisaw](https://discourse.nixos.org/u/chrisaw)'s [code](https://discourse.nixos.org/t/porting-vmware-workstation-to-nixos/5122/4) as base.

Due to VMware Workstation's proprietary nature this code contains some nasty workarounds for `SUID binaries` and `hardcoded paths`.

`vmware-workstation` package includes `enableInstaller` option to output `vmware-installer` binary and databases which won't work anyway due to non-FHS of NixOS.

I tested some functionalities like creating, running, exporting, snapshots, backups, restores, 3d acceleration using OpenGL and Vulkan, sound, networking, guest os tools, virtual printer drivers and usb redirection on VM. I also tested VDisk mounting to host and Network config utility.

I didn't test remote connection from VMware Workstation to VMware ESXi with this PR.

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
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/169966
base-commit: 01143883ff54230e4b450eb9378e2273999ae155
