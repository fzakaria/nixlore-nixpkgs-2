From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 6.0.0 -> 6.1.0
Date: Fri, 27 Aug 2021 09:55:37 +0000
Message-ID: <135877.c907079898@nixpkgs.nixlore.dev>
In-Reply-To: <135877@nixpkgs.nixlore.dev>
References: <135877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135877#issuecomment-907079898
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135877` at 66adfbaa run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- qemu_xen
- qemu_xen-light
- qemu_xen_4_10
- qemu_xen_4_10-light

  19 packages skipped due to time constraints:

- alpine-make-vm-image
- aqemu
- cloud-init
- cloud-utils
- cot (python39Packages.cot)
- gnome.gnome-boxes
- libguestfs
- lima
- multibootusb
- out-of-tree
- ...

  3 packages built successfully:

- nixos-install-tools
- qemu_kvm
- qemu_test

--------

Result of `nixpkgs-review pr 135877` at d344db95 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox

  43 packages skipped due to time constraints:

- alpine-make-vm-image
- aqemu
- cloud-init
- cloud-utils
- cot (python39Packages.cot)
- diffoscope
- gnome.gnome-boxes
- libguestfs
- lima
- linuxPackages-libre.virtualbox
- ...

  5 packages built successfully:

- nixos-install-tools
- qemu_kvm
- qemu_test
- qemu_xen (qemu_xen_4_10)
- qemu_xen-light (qemu_xen_4_10-light)

  4 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/virtualization/qemu/utils.nix:11:3:
```
   |
11 |   installPhase = ''
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/virtualization/qemu/default.nix:57:3:
```
   |
57 |   buildInputs = [ zlib glib perl pixman
   |   ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/applications/virtualization/qemu/utils.nix:4:3:
```
  |
4 |   name = "qemu-utils-${version}";
  |   ^
```
Near pkgs/applications/virtualization/qemu/utils.nix:5:3:
```
  |
5 |   version = qemu.version;
  |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'if exe_sign' doesn't match anything in file 'meson.build'
Near pkgs/applications/virtualization/qemu/default.nix:209:0:
```
    |
209 |     description = "A generic and open source machine emulator and virtualizer";
    | ^
```
