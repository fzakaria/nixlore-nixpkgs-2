From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] spice-protocol: 0.14.1 -> 0.14.3
Date: Fri, 16 Apr 2021 12:59:51 +0000
Message-ID: <119614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119614
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Changelog:
https://gitlab.freedesktop.org/spice/spice-protocol/-/blob/v0.14.3/CHANGELOG.md

This upgrade will also allow to upgrade `spice-vdagent` to 0.21.0 to solve CVE-2020-25650, CVE-2020-25651, CVE-2020-25652 and CVE-2020-25653 (it requires `spice-protocol` >= 0.14.03).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

The 8 failures seems to be unrelated to this change as they can be reproduced on master.

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- aqemu
- linuxPackages-libre.virtualbox
- linuxPackages_latest-libre.virtualbox
- multibootusb

  8 packages failed to build:

- cot (python38Packages.cot)
- libvmi
- python39Packages.cot
- qemu_xen (qemu_xen_4_10)
- qemu_xen-light (qemu_xen_4_10-light)
- qubes-core-vchan-xen
- xen
- xen-slim

  50 packages built:

- alpine-make-vm-image
- cloud-init
- cloud-utils
- gnome3.gnome-boxes
- kvm (qemu_kvm)
- libguestfs
- libguestfs-with-appliance
- linuxPackages.virtualbox
- linuxPackages_4_14.virtualbox
- linuxPackages_4_19.virtualbox
- linuxPackages_4_4.virtualbox
- linuxPackages_4_9.virtualbox
- linuxPackages_5_11.virtualbox
- linuxPackages_5_4.virtualbox
- linuxPackages_hardened.virtualbox
- linuxPackages_latest_hardened.virtualbox
- linuxPackages_latest_xen_dom0.virtualbox
- linuxPackages_latest_xen_dom0_hardened.virtualbox
- linuxPackages_lqx.virtualbox
- linuxPackages_testing_bcachefs.virtualbox
- linuxPackages_xanmod.virtualbox
- linuxPackages_xen_dom0.virtualbox
- linuxPackages_xen_dom0_hardened.virtualbox
- linuxPackages_zen.virtualbox
- looking-glass-client
- ocamlPackages.ocaml-freestanding
- open-watcom-bin
- out-of-tree
- python38Packages.guestfs
- python39Packages.guestfs
- qemu
- qemu-utils
- qemu_full
- qtemu
- remmina
- solo5
- spice
- spice-gtk (spice_gtk)
- spice-protocol (spice_protocol)
- spice-vdagent
- vagrant
- virtmanager (virt-manager)
- virtmanager-qt (virt-manager-qt)
- virtviewer (virt-viewer)
- virtualbox
- virtualboxHardened
- virtualboxHeadless
- virtualboxWithExtpack
- x11spice
- xorg.xf86videoqxl

---
GitHub: https://github.com/NixOS/nixpkgs/pull/119614
base-commit: 715214faeb00363cd49d65ef7a5b03442fae0014
