From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smartmontools: drop mailutils dependency by default
Date: Fri, 19 Feb 2021 18:03:13 +0000
Message-ID: <113303.c782241235@nixpkgs.nixlore.dev>
In-Reply-To: <113303@nixpkgs.nixlore.dev>
References: <113303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113303#issuecomment-782241235
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113303` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

13 packages marked as broken and skipped:

- libvirt_5_9_0
- linuxPackages-libre.zfs
- linuxPackages-libre.zfsStable
- linuxPackages-libre.zfsUnstable
- linuxPackages_hardkernel_4_14.zfs
- linuxPackages_hardkernel_4_14.zfsStable
- linuxPackages_hardkernel_4_14.zfsUnstable
- linuxPackages_hardkernel_latest.zfs
- linuxPackages_hardkernel_latest.zfsStable
- linuxPackages_hardkernel_latest.zfsUnstable
- linuxPackages_latest-libre.zfs
- linuxPackages_latest-libre.zfsStable
- linuxPackages_latest-libre.zfsUnstable

  1 package failed to build and already failed to build on hydra master:

- libvmi: log was empty

55 packages built:

- collectd
- collectd-data
- docker-machine-kvm
- docker-machine-kvm2
- easysnap
- gnome3.gnome-boxes
- gsmartcontrol
- haskellPackages.libvirt-hs
- haskellPackages.libzfs
- libguestfs
- libvirt
- libvirt-glib
- linuxPackages.zfs (linuxPackages.zfsStable ,linuxPackages.zfsUnstable ,linuxPackages_5_4.zfs ,linuxPackages_5_4.zfsStable ,linuxPackages_5_4.zfsUnstable)
- linuxPackages_4_14.zfs (linuxPackages_4_14.zfsStable ,linuxPackages_4_14.zfsUnstable)
- linuxPackages_4_19.zfs (linuxPackages_4_19.zfsStable ,linuxPackages_4_19.zfsUnstable)
- linuxPackages_4_4.zfs (linuxPackages_4_4.zfsStable ,linuxPackages_4_4.zfsUnstable)
- linuxPackages_4_9.zfs (linuxPackages_4_9.zfsStable ,linuxPackages_4_9.zfsUnstable)
- linuxPackages_5_10.zfs (linuxPackages_5_10.zfsStable ,linuxPackages_5_10.zfsUnstable)
- linuxPackages_5_11.zfs (linuxPackages_5_11.zfsStable ,linuxPackages_5_11.zfsUnstable ,linuxPackages_latest.zfs ,linuxPackages_latest.zfsStable ,linuxPackages_latest.zfsUnstable)
- linuxPackages_hardened.zfs (linuxPackages_hardened.zfsStable ,linuxPackages_hardened.zfsUnstable)
- linuxPackages_latest_hardened.zfs (linuxPackages_latest_hardened.zfsStable ,linuxPackages_latest_hardened.zfsUnstable)
- linuxPackages_latest_xen_dom0.zfs (linuxPackages_latest_xen_dom0.zfsStable ,linuxPackages_latest_xen_dom0.zfsUnstable)
- linuxPackages_latest_xen_dom0_hardened.zfs (linuxPackages_latest_xen_dom0_hardened.zfsStable ,linuxPackages_latest_xen_dom0_hardened.zfsUnstable)
- linuxPackages_lqx.zfs (linuxPackages_lqx.zfsStable ,linuxPackages_lqx.zfsUnstable)
- linuxPackages_testing_bcachefs.zfs (linuxPackages_testing_bcachefs.zfsStable ,linuxPackages_testing_bcachefs.zfsUnstable)
- linuxPackages_xen_dom0.zfs (linuxPackages_xen_dom0.zfsStable ,linuxPackages_xen_dom0.zfsUnstable)
- linuxPackages_xen_dom0_hardened.zfs (linuxPackages_xen_dom0_hardened.zfsStable ,linuxPackages_xen_dom0_hardened.zfsUnstable)
- linuxPackages_zen.zfs (linuxPackages_zen.zfsStable ,linuxPackages_zen.zfsUnstable)
- minikube
- minishift
- nixopsUnstable
- perl530Packages.SysVirt
- perl532Packages.SysVirt
- python37Packages.guestfs
- python37Packages.libvirt
- python38Packages.guestfs
- python38Packages.libvirt
- python39Packages.guestfs
- python39Packages.libvirt
- qemu_full
- rubyPackages.ruby-libvirt (rubyPackages_2_6.ruby-libvirt)
- rubyPackages_2_7.ruby-libvirt
- sanoid
- smartmontools
- terraform-full
- terraform-providers.libvirt
- tlp
- vagrant
- virt-manager
- virt-manager-qt
- virt-top
- virt-viewer
- virtlyst
- zfs (zfsStable ,zfsUnstable)
- zfstools

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

collectd-data:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/system/collectd/default.nix:47:5:
```
   |
47 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/system/collectd/data.nix:10:3:
```
   |
10 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
Unused argument: `fetchpatch`.
Near pkgs/tools/system/collectd/default.nix:1:26:
```
  |
1 | { lib, stdenv, fetchurl, fetchpatch, darwin, callPackage
  |                          ^
```
collectd:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/system/collectd/default.nix:47:5:
```
   |
47 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
libtool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/system/collectd/default.nix:20:3:
```
   |
20 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
perl is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/system/collectd/default.nix:20:3:
```
   |
20 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
Unused argument: `fetchpatch`.
Near pkgs/tools/system/collectd/default.nix:1:26:
```
  |
1 | { lib, stdenv, fetchurl, fetchpatch, darwin, callPackage
  |                          ^
```
docker-machine-kvm2:

`buildPhase` should probably contain `runHook preBuild`.

Near pkgs/development/go-modules/generic/default.nix:145:5:
```
    |
145 |     buildPhase = args.buildPhase or ''
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/go-modules/generic/default.nix:220:5:
```
    |
220 |     installPhase = args.installPhase or ''
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

easysnap:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/backup/easysnap/default.nix:27:5:
```
   |
27 |     license     = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/backup/easysnap/default.nix:14:3:
```
   |
14 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

gnome3.gnome-boxes:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/desktops/gnome-3/apps/gnome-boxes/default.nix:141:5:
```
    |
141 |     license = licenses.gpl3;
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

gsmartcontrol:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/misc/gsmartcontrol/default.nix:13:5:
```
   |
13 |     ./fix-paths.patch
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

haskellPackages.libvirt-hs:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/haskell-modules/generic-builder.nix:640:3:
```
    |
640 |   meta = { inherit homepage license platforms; }
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

haskellPackages.libzfs:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/haskell-modules/generic-builder.nix:640:3:
```
    |
640 |   meta = { inherit homepage license platforms; }
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

libguestfs:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/libguestfs/default.nix:90:5:
```
   |
90 |     license = with licenses; [ gpl2 lgpl21 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/libguestfs/default.nix:90:5:
```
   |
90 |     license = with licenses; [ gpl2 lgpl21 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
bison is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/libguestfs/default.nix:23:3:
```
   |
23 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
flex is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/libguestfs/default.nix:23:3:
```
   |
23 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
getopt is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/libguestfs/default.nix:23:3:
```
   |
23 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
perl is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/libguestfs/default.nix:23:3:
```
   |
23 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
yacc is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/libguestfs/default.nix:23:3:
```
   |
23 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/libguestfs/default.nix:49:15:
```
   |
49 |   patches = [ ./libguestfs-syms.patch ];
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

libvirt-glib:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/libvirt-glib/default.nix:21:3:
```
   |
21 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
gobject-introspection is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/libvirt-glib/default.nix:16:3:
```
   |
16 |   buildInputs = [ libcap_ng libvirt libxml2 gobject-introspection ];
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

libvirt:

Meson uses CMake as a fallback dependency resolution method and it likely is not necessary here. The message about cmake not being found is purely informational.

Near pkgs/development/libraries/libvirt/default.nix:54:3:
```
   |
54 |   nativeBuildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/meson-cmake.md
perl is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/libvirt/default.nix:62:3:
```
   |
62 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
pkg-config is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/libvirt/default.nix:62:3:
```
   |
62 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
util-linux is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/libvirt/default.nix:62:3:
```
   |
62 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/libvirt/default.nix:51:5:
```
   |
51 |     ./0001-meson-patch-in-an-install-prefix-for-building-on-nix.patch
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Unused argument: `autoreconfHook`.
Near pkgs/development/libraries/libvirt/default.nix:2:16:
```
  |
2 | , makeWrapper, autoreconfHook, fetchpatch
  |                ^
```
Unused argument: `fetchpatch`.
Near pkgs/development/libraries/libvirt/default.nix:2:32:
```
  |
2 | , makeWrapper, autoreconfHook, fetchpatch
  |                                ^
```
libvmi:

A likely typo in `libVersion` argument was found, did you mean `version`?

Near pkgs/development/libraries/libvmi/default.nix:18:3:
```
   |
18 |   libVersion = "0.0.12";
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md
`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/libvmi/default.nix:47:5:
```
   |
47 |     license = with licenses; [ gpl3 lgpl3 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
`lgpl3` is a deprecated license, check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/libvmi/default.nix:47:5:
```
   |
47 |     license = with licenses; [ gpl3 lgpl3 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

minikube:

`buildPhase` should probably contain `runHook preBuild`.

Near pkgs/development/go-modules/generic/default.nix:145:5:
```
    |
145 |     buildPhase = args.buildPhase or ''
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/go-modules/generic/default.nix:220:5:
```
    |
220 |     installPhase = args.installPhase or ''
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

minishift:

error: no-flags-array
`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/applications/networking/cluster/minishift/default.nix:37:3:
```
   |
37 |   buildFlagsArray = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md

nixopsUnstable:

`lgpl3` is a deprecated license, check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/cluster/nixops/default.nix:25:19:
```
   |
25 |                   license = lib.licenses.lgpl3;
   |                   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
poetry is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/tools/poetry2nix/poetry2nix/plugins.nix:21:7:
```
   |
21 |       buildInputs = drv.buildInputs ++ drv.propagatedBuildInputs ++ buildInputs;
   |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
URI literals are deprecated.
Near pkgs/applications/networking/cluster/nixops/default.nix:21:30:
```
   |
21 |                   homepage = https://github.com/NixOS/nixops;
   |                              ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md

python37Packages.libvirt:

`lgpl2` is a deprecated license, check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/libvirt/default.nix:25:5:
```
   |
25 |     license = licenses.lgpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python38Packages.libvirt:

`lgpl2` is a deprecated license, check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/libvirt/default.nix:25:5:
```
   |
25 |     license = licenses.lgpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python39Packages.libvirt:

`lgpl2` is a deprecated license, check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/libvirt/default.nix:25:5:
```
   |
25 |     license = licenses.lgpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

qemu_full:

Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/applications/virtualization/qemu/default.nix:80:3:
```
   |
80 |   enableParallelBuilding = true;
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md
makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/virtualization/qemu/default.nix:56:3:
```
   |
56 |   buildInputs =
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
perl is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/virtualization/qemu/default.nix:56:3:
```
   |
56 |   buildInputs =
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

sanoid:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/backup/sanoid/default.nix:71:5:
```
   |
71 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
perl is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/backup/sanoid/default.nix:41:3:
```
   |
41 |   buildInputs = with perlPackages; [ perl ConfigIniFiles CaptureTiny ];
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/backup/sanoid/default.nix:43:3:
```
   |
43 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

terraform-full:

makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/networking/cluster/terraform/default.nix:120:13:
```
    |
120 |             buildInputs = [ makeWrapper ];
    |             ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/cluster/terraform/default.nix:143:9:
```
    |
143 |         ./provider-path.patch
    |         ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/cluster/terraform/default.nix:144:9:
```
    |
144 |         (fetchpatch {
    |         ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/cluster/terraform/default.nix:155:17:
```
    |
155 |     patches = [ ./provider-path.patch ];
    |                 ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/cluster/terraform/default.nix:163:17:
```
    |
163 |     patches = [ ./provider-path.patch ];
    |                 ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

terraform-providers.libvirt:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/cluster/terraform-providers/libvirt/default.nix:27:5:
```
   |
27 |     (fetchpatch {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

tlp:

perl is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/misc/tlp/default.nix:38:3:
```
   |
38 |   buildInputs = [ perl ];
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

vagrant:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/tools/vagrant/default.nix:54:5:
```
   |
54 |     ./unofficial-installation-nowarn.patch
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/tools/vagrant/default.nix:55:5:
```
   |
55 |     ./use-system-bundler-version.patch
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/tools/vagrant/default.nix:56:5:
```
   |
56 |     ./0004-Support-system-installed-plugins.patch
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Unused argument: `fetchpatch`.
Near pkgs/development/tools/vagrant/default.nix:2:62:
```
  |
2 | , libguestfs, qemu, writeText, withLibvirt ? stdenv.isLinux, fetchpatch
  |                                                              ^
```
virtlyst:

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/web-apps/virtlyst/default.nix:20:3:
```
   |
20 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/web-apps/virtlyst/default.nix:26:15:
```
   |
26 |   patches = [ ./add-admin-password-env.patch ];
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

virt-manager:

Unused argument: `glib`.
Near pkgs/applications/virtualization/virt-manager/default.nix:4:30:
```
  |
4 | , gsettings-desktop-schemas, glib, libosinfo, gnome3
  |                              ^
```
virt-manager-qt:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/virtualization/virt-manager/qt.nix:48:5:
```
   |
48 |     license     = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
util-linux is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/virtualization/virt-manager/qt.nix:32:3:
```
   |
32 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

virt-top:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/virtualization/virt-top/default.nix:29:5:
```
   |
29 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/virtualization/virt-top/default.nix:24:3:
```
   |
24 |   buildPhase = "make opt";
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/virtualization/virt-top/default.nix:14:5:
```
   |
14 |     (fetchpatch {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

virt-viewer:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/virtualization/virt-viewer/default.nix:39:5:
```
   |
39 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

zfs:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'zfs-import-cache.service' doesn't match anything in file '/nix/store/i8c5dcfv10b6rbn2r1jqjdjj3v5kmzgj-zfs-user-2.0.3/etc/systemd/system/zfs-import.target'
substituteStream(): WARNING: pattern 'zfs-import-cache.service' doesn't match anything in file '/nix/store/i8c5dcfv10b6rbn2r1jqjdjj3v5kmzgj-zfs-user-2.0.3/etc/systemd/system/zfs-mount.service'
substituteStream(): WARNING: pattern 'zfs-import-cache.service' doesn't match anything in file '/nix/store/i8c5dcfv10b6rbn2r1jqjdjj3v5kmzgj-zfs-user-2.0.3/etc/systemd/system/zfs-share.service'
substituteStream(): WARNING: pattern 'zfs-import-cache.service' doesn't match anything in file '/nix/store/i8c5dcfv10b6rbn2r1jqjdjj3v5kmzgj-zfs-user-2.0.3/etc/systemd/system/zfs-volume-wait.service'
substituteStream(): WARNING: pattern 'zfs-import-cache.service' doesn't match anything in file '/nix/store/i8c5dcfv10b6rbn2r1jqjdjj3v5kmzgj-zfs-user-2.0.3/etc/systemd/system/zfs-volumes.target'
substituteStream(): WARNING: pattern 'zfs-import-cache.service' doesn't match anything in file '/nix/store/i8c5dcfv10b6rbn2r1jqjdjj3v5kmzgj-zfs-user-2.0.3/etc/systemd/system/zfs-zed.service'
substituteStream(): WARNING: pattern 'zfs-import-cache.service' doesn't match anything in file '/nix/store/i8c5dcfv10b6rbn2r1jqjdjj3v5kmzgj-zfs-user-2.0.3/etc/systemd/system/zfs.target'
```
Please check the offending substituteInPlace for typos or changes in source.

zfstools:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/filesystems/zfstools/default.nix:30:3:
```
   |
30 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/filesystems/zfstools/default.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

libvmi fails because xen-4.10.4 fails:
```
make[8]: *** [Makefile.housekeeping:916: bin/flexboot_nodnic.o] Error 1
make[8]: *** Waiting for unfinished jobs....
interface/hyperv/vmbus.c: In function 'vmbus_probe_channels':
interface/hyperv/vmbus.c:1174:11: warning: taking address of packed member of 'struct vmbus_offer_channel' may result in an unaligned pointer value [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Waddress-of-packed-member-Waddress-of-packed-member8;;]
1174 |    type = &offer->type;
|           ^~~~~~~~~~~~
interface/hyperv/vmbus.c: In function 'vmbus_reset_channels':
interface/hyperv/vmbus.c:1301:11: warning: taking address of packed member of 'struct vmbus_offer_channel' may result in an unaligned pointer value [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Waddress-of-packed-member-Waddress-of-packed-member8;;]
1301 |    type = &offer->type;
|           ^~~~~~~~~~~~
```
