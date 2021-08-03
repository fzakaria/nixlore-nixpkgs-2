From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acpica-tools,iasl: 20200430 -> 20210730
Date: Tue, 03 Aug 2021 11:47:03 +0000
Message-ID: <132515.c891780236@nixpkgs.nixlore.dev>
In-Reply-To: <132515@nixpkgs.nixlore.dev>
References: <132515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132515#issuecomment-891780236
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132515` at 10d66845 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  16 packages built successfully:

- OVMF
- OVMF-CSM
- OVMF-secureBoot
- acpica-tools
- acpidump-all
- coreboot-utils
- fwts
- iasl
- libvmi
- qemu_xen (qemu_xen_4_10)
- qemu_xen-light (qemu_xen_4_10-light)
- qubes-core-vchan-xen
- seabios
- xen (xenPackages.xen-vanilla ,xenPackages.xen_4_10-vanilla ,xen_4_10)
- xen-light (xenPackages.xen-light ,xenPackages.xen_4_10-light ,xen_4_10-light)
- xen-slim (xenPackages.xen-slim ,xenPackages.xen_4_10-slim ,xen_4_10-slim)

  6 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

flex is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/compilers/iasl/default.nix:16:3:
```
   |
16 |   buildInputs = [ bison flex ];
   |   ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/compilers/iasl/default.nix:1:25:
```
  |
1 | {lib, stdenv, fetchurl, fetchpatch, bison, flex}:
  |                         ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/compilers/iasl/default.nix:24:3:
```
   |
24 |   meta = {
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

bison is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/compilers/iasl/default.nix:16:3:
```
   |
16 |   buildInputs = [ bison flex ];
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/compilers/iasl/default.nix:18:3:
```
   |
18 |   installPhase =
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/system/acpica-tools/default.nix:33:5:
```
   |
33 |     license = with licenses; [ gpl2 bsd3 ];
   |     ^
```
--------

Result of `nixpkgs-review pr 132515` at 10d66845 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- OVMF-CSM
- coreboot-utils
- libvmi
- qemu_xen
- qemu_xen-light
- qemu_xen_4_10
- qemu_xen_4_10-light
- qubes-core-vchan-xen

  6 packages built successfully:

- OVMF
- OVMF-secureBoot
- acpica-tools
- acpidump-all
- fwts
- iasl

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/system/acpica-tools/default.nix:33:5:
```
   |
33 |     license = with licenses; [ gpl2 bsd3 ];
   |     ^
```
