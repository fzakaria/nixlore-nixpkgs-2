From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iasl: drop package
Date: Sun, 08 Aug 2021 12:11:28 +0000
Message-ID: <133120.c894788312@nixpkgs.nixlore.dev>
In-Reply-To: <133120@nixpkgs.nixlore.dev>
References: <133120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133120#issuecomment-894788312
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133120` at bd5d8cee run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- OVMF-CSM
- coreboot-utils
- libvmi
- qemu_xen
- qemu_xen-light
- qemu_xen_4_10
- qemu_xen_4_10-light
- qubes-core-vchan-xen

  5 packages built successfully:

- OVMF
- OVMF-secureBoot
- acpica-tools
- acpidump-all
- fwts

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/misc/coreboot-utils/default.nix:92:7:
```
   |
92 |       installPhase = "install -Dm755 acpidump-all $out/bin/acpidump-all";
   |       ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/misc/coreboot-utils/default.nix:9:5:
```
  |
9 |     license = licenses.gpl2;
  |     ^
```
--------

Result of `nixpkgs-review pr 133120` at bd5d8cee run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox

  7 packages skipped due to time constraints:

- linuxPackages-libre.virtualbox
- linuxPackages_latest-libre.virtualbox
- linuxPackages_xanmod.virtualbox
- qemu_xen (qemu_xen_4_10)
- virtualbox
- virtualboxHeadless
- virtualboxWithExtpack

  28 packages built successfully:

- OVMF
- OVMF-CSM
- OVMF-secureBoot
- acpica-tools
- acpidump-all
- coreboot-utils
- fwts
- libvmi
- linuxPackages.virtualbox (linuxPackages_5_10.virtualbox)
- linuxPackages_4_14.virtualbox
- linuxPackages_4_19.virtualbox
- linuxPackages_4_4.virtualbox
- linuxPackages_4_9.virtualbox
- linuxPackages_5_12.virtualbox
- linuxPackages_5_13.virtualbox (linuxPackages_latest.virtualbox)
- linuxPackages_5_4.virtualbox
- linuxPackages_hardened.virtualbox
- linuxPackages_latest_hardened.virtualbox
- linuxPackages_lqx.virtualbox
- linuxPackages_testing_bcachefs.virtualbox
- linuxPackages_zen.virtualbox
- qemu_xen-light (qemu_xen_4_10-light)
- qubes-core-vchan-xen
- seabios
- virtualboxHardened
- xen (xenPackages.xen-vanilla ,xenPackages.xen_4_10-vanilla ,xen_4_10)
- xen-light (xenPackages.xen-light ,xenPackages.xen_4_10-light ,xen_4_10-light)
- xen-slim (xenPackages.xen-slim ,xenPackages.xen_4_10-slim ,xen_4_10-slim)

  31 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

bc is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/compilers/edk2/default.nix:76:7:
```
   |
76 |       buildInputs = [ bc pythonEnv ] ++ attrs.buildInputs or [];
   |       ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/virtualization/seabios/default.nix:32:3:
```
   |
32 |   installPhase = ''
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

python2.pkgs.wrapPython is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/virtualization/xen/generic.nix:70:3:
```
   |
70 |   buildInputs = [
   |   ^
```
- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`makeFlags` cannot contain spaces, please use `makeFlagsArray` in Bash.

Near pkgs/applications/virtualization/xen/generic.nix:209:3:
```
    |
209 |   makeFlags = [ "PREFIX=$(out) CONFIG_DIR=/etc" "XEN_SCRIPT_DIR=/etc/xen/scripts" ]
    |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/virtualization/xen/generic.nix:139:5:
```
    |
139 |     ./0005-makefile-fix-efi-mountdir-use.patch
    |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/virtualization/seabios/default.nix:45:5:
```
   |
45 |     license = licenses.lgpl3;
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/misc/coreboot-utils/default.nix:92:7:
```
   |
92 |       installPhase = "install -Dm755 acpidump-all $out/bin/acpidump-all";
   |       ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

util-linux is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/compilers/edk2/default.nix:76:7:
```
   |
76 |       buildInputs = [ bc pythonEnv ] ++ attrs.buildInputs or [];
   |       ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/virtualization/xen/generic.nix:256:5:
```
    |
256 |     license = lib.licenses.gpl2;
    |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/virtualization/xen/generic.nix:138:5:
```
    |
138 |     ./0004-makefile-use-efi-ld.patch
    |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/virtualization/OVMF/default.nix:61:3:
```
   |
61 |   meta = {
   |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'SBINDIR="/nix/store/yz5lbwpjy5188df4rzn3wwqpa9sirfl8-xen-4.10.4/sbin"' doesn't match anything in file '/nix/store/yz5lbwpjy5188df4rzn3wwqpa9sirfl8-xen-4.10.4/etc/xen/scripts/hotplugpath.sh'
Near pkgs/applications/virtualization/xen/generic.nix:248:0:
```
    |
248 |     description = "Xen hypervisor and related components"
    | ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

which is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/virtualization/xen/generic.nix:70:3:
```
   |
70 |   buildInputs = [
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

cmake is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/virtualization/xen/generic.nix:70:3:
```
   |
70 |   buildInputs = [
   |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/include/curses.h' doesn't match anything in file 'tools/xenstat/Makefile'
Near pkgs/applications/virtualization/xen/generic.nix:248:0:
```
    |
248 |     description = "Xen hypervisor and related components"
    | ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/virtualization/xen/generic.nix:220:3:
```
    |
220 |   installPhase = ''
    |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/misc/coreboot-utils/default.nix:9:5:
```
  |
9 |     license = licenses.gpl2;
  |     ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'SBINDIR="/nix/store/3n8hzckx9pj9zgmridw0zk3gzcdxr1yw-xen-4.10.4/sbin"' doesn't match anything in file '/nix/store/3n8hzckx9pj9zgmridw0zk3gzcdxr1yw-xen-4.10.4/etc/xen/scripts/hotplugpath.sh'
Near pkgs/applications/virtualization/xen/generic.nix:248:0:
```
    |
248 |     description = "Xen hypervisor and related components"
    | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/fwts/default.nix:29:5:
```
   |
29 |     license = licenses.gpl2;
   |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

bison is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/os-specific/linux/fwts/default.nix:15:3:
```
   |
15 |   buildInputs = [ glib pcre json_c flex bison dtc pciutils dmidecode acpica-tools libbsd ];
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

flex is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/virtualization/xen/generic.nix:70:3:
```
   |
70 |   buildInputs = [
   |   ^
```
- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`buildFlags` cannot contain spaces, please use `buildFlagsArray` in Bash.

Near pkgs/applications/virtualization/OVMF/default.nix:32:3:
```
   |
32 |   buildFlags =
   |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr' doesn't match anything in file 'tools/libfsimage/common/fsimage_plugin.c'
Near pkgs/applications/virtualization/xen/generic.nix:248:0:
```
    |
248 |     description = "Xen hypervisor and related components"
    | ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/applications/virtualization/xen/generic.nix:63:3:
```
   |
63 |   name = "xen-${version}";
   |   ^
```
Near pkgs/applications/virtualization/xen/4.10.nix:41:3:
```
   |
41 |   version = "4.10.4";
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

flex is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/os-specific/linux/fwts/default.nix:15:3:
```
   |
15 |   buildInputs = [ glib pcre json_c flex bison dtc pciutils dmidecode acpica-tools libbsd ];
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/virtualization/xen/generic.nix:136:5:
```
    |
136 |     ./0000-fix-ipxe-src.patch
    |     ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(CC) $(CFLAGS) -v' doesn't match anything in file 'xen/Makefile'
Near pkgs/applications/virtualization/xen/generic.nix:248:0:
```
    |
248 |     description = "Xen hypervisor and related components"
    | ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/virtualization/xen/generic.nix:137:5:
```
    |
137 |     ./0000-fix-install-python.patch
    |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/applications/virtualization/seabios/default.nix:21:3:
```
   |
21 |   configurePhase = ''
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

pandoc is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/virtualization/xen/generic.nix:70:3:
```
   |
70 |   buildInputs = [
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

bison is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/virtualization/xen/generic.nix:70:3:
```
   |
70 |   buildInputs = [
   |   ^
```
