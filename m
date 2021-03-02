From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] remove many unused inputs; amule, python27Packages.requests: mark broken; Revert "qemu: guard desktop file removal"
Date: Tue, 02 Mar 2021 15:57:34 +0000
Message-ID: <114768.c789012543@nixpkgs.nixlore.dev>
In-Reply-To: <114768@nixpkgs.nixlore.dev>
References: <114768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114768#issuecomment-789012543
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 114768` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

5 packages marked as broken and skipped:

- linuxPackages-libre.virtualbox
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox
- linuxPackages_latest-libre.virtualbox
- multibootusb

1 package blacklisted:

- tests.nixos-functions.nixosTest-test

  5 packages failed to build and already failed to build on hydra master:

- aqemu: plain log <https://termbin.com/ywp8>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/9b726a4995be9056f6c8f084f95f7360/raw/index.html>
- qemu_xen: log was empty
- (qemu_xen_4_10): log was empty
- qemu_xen-light: log was empty
- (qemu_xen_4_10-light): log was empty

49 packages built:

- alpine-make-vm-image
- clipit
- cloud-init
- cloud-utils
- cot (python38Packages.cot)
- gammastep
- libayatana-appindicator (libayatana-appindicator-gtk3)
- libayatana-appindicator-gtk2
- libguestfs
- linuxPackages.virtualbox (linuxPackages_5_4.virtualbox)
- linuxPackages_4_14.virtualbox
- linuxPackages_4_19.virtualbox
- linuxPackages_4_4.virtualbox
- linuxPackages_4_9.virtualbox
- linuxPackages_5_10.virtualbox
- linuxPackages_5_11.virtualbox (linuxPackages_latest.virtualbox)
- linuxPackages_hardened.virtualbox
- linuxPackages_latest_hardened.virtualbox
- linuxPackages_latest_xen_dom0.virtualbox
- linuxPackages_latest_xen_dom0_hardened.virtualbox
- linuxPackages_lqx.virtualbox
- linuxPackages_testing_bcachefs.virtualbox
- linuxPackages_xen_dom0.virtualbox
- linuxPackages_xen_dom0_hardened.virtualbox
- linuxPackages_zen.virtualbox
- modem-manager-gui
- open-watcom-bin
- out-of-tree
- pasystray
- python37Packages.cot
- python37Packages.guestfs
- python37Packages.jq
- python38Packages.guestfs
- python38Packages.jq
- python39Packages.cot
- python39Packages.guestfs
- python39Packages.jq
- qemu
- qemu-utils
- qemu_full
- qemu_kvm
- qemu_test
- qtemu
- solo5
- vagrant
- virtualbox
- virtualboxHardened
- virtualboxHeadless
- virtualboxWithExtpack

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

aqemu:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/virtualization/aqemu/default.nix:22:5:
```
   |
22 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

clipit:

warning: unclear-gpl
`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/clipit/default.nix:31:5:
```
   |
31 |     license     = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

cloud-init:

warning: unused-argument
Unused argument: `pytest`.
Near pkgs/tools/virtualization/cloud-init/default.nix:11:3:
```
   |
11 | , pytest
   |   ^
```
cloud-utils:

warning: unclear-gpl
`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/misc/cloud-utils/default.nix:53:5:
```
   |
53 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/misc/cloud-utils/default.nix:51:3:
```
   |
51 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: unused-argument
Unused argument: `euca2ools`.
Near pkgs/tools/misc/cloud-utils/default.nix:3:30:
```
  |
3 | , wget, python3, qemu-utils, euca2ools
  |                              ^
```
cot:

warning: unused-argument
Unused argument: `argcomplete`.
Near pkgs/development/python-modules/cot/default.nix:2:3:
```
  |
2 | , argcomplete, colorlog, pyvmomi, requests, verboselogs
  |   ^
```
warning: unused-argument
Unused argument: `pytest`.
Near pkgs/development/python-modules/cot/default.nix:4:9:
```
  |
4 | , mock, pytest, pytest-mock, pytestCheckHook, qemu
  |         ^
```
libguestfs:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/libguestfs/default.nix:90:5:
```
   |
90 |     license = with licenses; [ gpl2 lgpl21 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/libguestfs/default.nix:90:5:
```
   |
90 |     license = with licenses; [ gpl2 lgpl21 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

linuxPackages_4_14.virtualbox:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/virtualization/virtualbox/default.nix:232:5:
```
    |
232 |     license = licenses.gpl2;
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

linuxPackages_4_19.virtualbox:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/virtualization/virtualbox/default.nix:232:5:
```
    |
232 |     license = licenses.gpl2;
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

linuxPackages_4_4.virtualbox:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/virtualization/virtualbox/default.nix:232:5:
```
    |
232 |     license = licenses.gpl2;
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

linuxPackages_4_9.virtualbox:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/virtualization/virtualbox/default.nix:232:5:
```
    |
232 |     license = licenses.gpl2;
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

linuxPackages_5_10.virtualbox:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/virtualization/virtualbox/default.nix:232:5:
```
    |
232 |     license = licenses.gpl2;
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

linuxPackages_5_11.virtualbox:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/virtualization/virtualbox/default.nix:232:5:
```
    |
232 |     license = licenses.gpl2;
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

linuxPackages_hardened.virtualbox:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/virtualization/virtualbox/default.nix:232:5:
```
    |
232 |     license = licenses.gpl2;
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

linuxPackages_latest_hardened.virtualbox:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/virtualization/virtualbox/default.nix:232:5:
```
    |
232 |     license = licenses.gpl2;
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

linuxPackages_latest_xen_dom0_hardened.virtualbox:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/virtualization/virtualbox/default.nix:232:5:
```
    |
232 |     license = licenses.gpl2;
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

linuxPackages_latest_xen_dom0.virtualbox:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/virtualization/virtualbox/default.nix:232:5:
```
    |
232 |     license = licenses.gpl2;
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

linuxPackages_lqx.virtualbox:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/virtualization/virtualbox/default.nix:232:5:
```
    |
232 |     license = licenses.gpl2;
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

linuxPackages_testing_bcachefs.virtualbox:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/virtualization/virtualbox/default.nix:232:5:
```
    |
232 |     license = licenses.gpl2;
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

linuxPackages.virtualbox:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/virtualization/virtualbox/default.nix:232:5:
```
    |
232 |     license = licenses.gpl2;
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

linuxPackages_xen_dom0_hardened.virtualbox:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/virtualization/virtualbox/default.nix:232:5:
```
    |
232 |     license = licenses.gpl2;
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

linuxPackages_xen_dom0.virtualbox:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/virtualization/virtualbox/default.nix:232:5:
```
    |
232 |     license = licenses.gpl2;
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

linuxPackages_zen.virtualbox:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/virtualization/virtualbox/default.nix:232:5:
```
    |
232 |     license = licenses.gpl2;
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

modem-manager-gui:

warning: unclear-gpl
`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/modem-manager-gui/default.nix:60:5:
```
   |
60 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python37Packages.cot:

warning: unused-argument
Unused argument: `argcomplete`.
Near pkgs/development/python-modules/cot/default.nix:2:3:
```
  |
2 | , argcomplete, colorlog, pyvmomi, requests, verboselogs
  |   ^
```
warning: unused-argument
Unused argument: `pytest`.
Near pkgs/development/python-modules/cot/default.nix:4:9:
```
  |
4 | , mock, pytest, pytest-mock, pytestCheckHook, qemu
  |         ^
```
python39Packages.cot:

warning: unused-argument
Unused argument: `argcomplete`.
Near pkgs/development/python-modules/cot/default.nix:2:3:
```
  |
2 | , argcomplete, colorlog, pyvmomi, requests, verboselogs
  |   ^
```
warning: unused-argument
Unused argument: `pytest`.
Near pkgs/development/python-modules/cot/default.nix:4:9:
```
  |
4 | , mock, pytest, pytest-mock, pytestCheckHook, qemu
  |         ^
```
qemu_full:

warning: unnecessary-parallel-building
Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/applications/virtualization/qemu/default.nix:80:3:
```
   |
80 |   enableParallelBuilding = true;
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md

qemu_kvm:

warning: unnecessary-parallel-building
Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/applications/virtualization/qemu/default.nix:80:3:
```
   |
80 |   enableParallelBuilding = true;
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md

qemu:

warning: unnecessary-parallel-building
Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/applications/virtualization/qemu/default.nix:80:3:
```
   |
80 |   enableParallelBuilding = true;
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md

qemu_test:

warning: unnecessary-parallel-building
Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/applications/virtualization/qemu/default.nix:80:3:
```
   |
80 |   enableParallelBuilding = true;
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md

qemu_xen-light:

warning: unnecessary-parallel-building
Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/applications/virtualization/qemu/default.nix:80:3:
```
   |
80 |   enableParallelBuilding = true;
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md

qemu_xen:

warning: unnecessary-parallel-building
Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/applications/virtualization/qemu/default.nix:80:3:
```
   |
80 |   enableParallelBuilding = true;
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md

qtemu:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/virtualization/qtemu/default.nix:41:5:
```
   |
41 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unused-argument
Unused argument: `makeWrapper`.
Near pkgs/applications/virtualization/qtemu/default.nix:1:72:
```
  |
1 | { lib, mkDerivation, fetchFromGitLab, pkg-config, qmake, qtbase, qemu, makeWrapper }:
  |                                                                        ^
```
tests.nixos-functions.nixosTest-test:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near nixos/lib/testing-python.nix:64:7:
```
   |
64 |       buildCommand =
   |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: license-missing
Package is missing a license

Near nixos/lib/testing-python.nix:64:7:
```
   |
64 |       buildCommand =
   |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md

vagrant:

warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/development/tools/vagrant/default.nix:2:62:
```
  |
2 | , libguestfs, qemu, writeText, withLibvirt ? stdenv.isLinux, fetchpatch
  |                                                              ^
```
virtualboxHeadless:

warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'PSHCLFORMATDATA' doesn't match anything in file 'src/VBox/HostServices/SharedClipboard/VBoxSharedClipboardSvc-x11-stubs.cpp'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
