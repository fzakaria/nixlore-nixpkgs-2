From: "Slabity" <Slabity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linuxPackages_testing: remove unused options for 6.2
Date: Thu, 02 Feb 2023 21:59:33 +0000
Message-ID: <214272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214272
X-GitHub-Login: Slabity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

With Linux 6.2 comes a number of options removed. Compiling this version with the current config leads to a number of errors:

```
error: builder for '/nix/store/dycr59lccpmsifb0w5ssfjhn0cnzlihh-linux-config-6.2-rc2.drv' failed with exit code 255;
       last 10 log lines:
       > GOT: #
       > GOT: make[1]: Leaving directory '/build/linux-6.2-rc2/build'
       > GOT: make: Leaving directory '/build/linux-6.2-rc2'
       > warning: unused option: ANDROID
       > error: unused option: DRM_VMWGFX_FBCON
       > error: unused option: EFI_GENERIC_STUB_INITRD_CMDLINE_LOADER
       > error: unused option: NFSD_V2_ACL
       > error: unused option: RANDOM_TRUST_BOOTLOADER
       > error: unused option: RANDOM_TRUST_CPU
       > error: unused option: SQUASHFS_DECOMP_MULTI_PERCPU
```

This PR removes these options for version 6.2+

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

I've successfully compiled the 6.2-rc2 kernel with this change and had no compilation errors.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/214272
base-commit: bfd8c5ee94def4d8e9b813a2df612c54a516435e
