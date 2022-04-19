From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/uboot-builder: allow setting specific dtb
Date: Tue, 19 Apr 2022 08:55:36 +0000
Message-ID: <169297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169297
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Uboot on Raspberry Pi's is loading the wrong DTB file for some unknown reason. For example on a Pi 3B it's loading bcm2837 instead of bcm2710. This has been corrected with the following fixup on the `linux-rpi` kernel: https://github.com/NixOS/nixpkgs/blob/b235fa2abc957923e7381bfca84f54bed453c6e9/pkgs/os-specific/linux/kernel/linux-rpi.nix#L58

However, this fixup doesn't work anymore if custom `hardware.deviceTree.overlays` are used, since the overlays are compiled from source (?). I've looked for a proper workaround and came up with this patch. This patch allows specifying a specific DTB that needs to be loaded, instead of Uboot choosing one. The `boot.loader.generic-extlinux-compatible` [already supports this option](https://github.com/NixOS/nixpkgs/blob/7b38b03d76ab71bdc8dc325e3f6338d984cc35ca/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix#L57) but this isn't passed by the raspberrypi uboot builder.

For the Pi 3B i've used this setting to fixate the correct DTB:
```
hardware.deviceTree.name = "broadcom/bcm2710-rpi-3-b.dtb";
```
###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [x] aarch64-linux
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
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/169297
base-commit: 7665c2e599ee8247d662de92d9412931c626b053
