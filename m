From: "messemar" <messemar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pkgs: add ASIX ax99100 out of tree kernel module
Date: Wed, 22 Jun 2022 08:20:26 +0000
Message-ID: <178547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178547
X-GitHub-Login: messemar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This PR adds the linux kernel module for ax99100 based serial and parallel port devices.
The ASIX AX99100 micro chip os a Serail and Parallel Port chip that can be built on top of PCIe 2.0 devices, including 
M.2 

Uncomplete list of devices with an AX99100 serial and parallel port interface:
- https://www.delock.de/produkt/89556/merkmale.html?setLanguage=en
- https://www.delock.de/produkt/95270/merkmale.html?f=s

Homepage: https://www.asix.com.tw/en/product/Interface/PCIe_Bridge/AX99100

###### Things done

- Built on platform(s)
  - [x ] x86_64-linux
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
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

`nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` showed 
```bash
23 packages marked as broken and skipped:
linuxKernel.packages.linux_4_14.ax99100 linuxKernel.packages.linux_4_14_hardened.ax99100 linuxKernel.packages.linux_4_19.ax99100 linuxKernel.packages.linux_4_19_hardened.ax99100 linuxKernel.packages.linux_4_9.ax99100 linuxKernel.packages.linux_5_10.ax99100 linuxKernel.packages.linux_5_10_hardened.ax99100 linuxKernel.packages.linux_5_15.ax99100 linuxKernel.packages.linux_5_15_hardened.ax99100 linuxKernel.packages.linux_5_17.ax99100 linuxKernel.packages.linux_5_17_hardened.ax99100 linuxKernel.packages.linux_5_18.ax99100 linuxKernel.packages.linux_5_18_hardened.ax99100 linuxKernel.packages.linux_5_4.ax99100 linuxKernel.packages.linux_5_4_hardened.ax99100 linuxKernel.packages.linux_hardened.ax99100 linuxKernel.packages.linux_latest_libre.ax99100 linuxKernel.packages.linux_libre.ax99100 linuxKernel.packages.linux_lqx.ax99100 linuxKernel.packages.linux_testing_bcachefs.ax99100 linuxKernel.packages.linux_xanmod.ax99100 linuxKernel.packages.linux_xanmod_latest.ax99100 linuxKernel.packages.linux_zen.ax99100
```
Is this something I need to fix? 
I have built a subset of these derivations and it works.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/178547
base-commit: 7c8eebb939856399d97ca83e0881cb44f78c921b
