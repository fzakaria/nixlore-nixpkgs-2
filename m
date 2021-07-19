From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] qemu: add patches for CVE-2021-3545, CVE-2021-3546
Date: Mon, 19 Jul 2021 00:40:14 +0000
Message-ID: <130578.c882145447@nixpkgs.nixlore.dev>
In-Reply-To: <130578@nixpkgs.nixlore.dev>
References: <130578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130578#issuecomment-882145447
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130578` at 733fbba5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox

  1 package failed to build:

- aqemu <https://gist.github.com/fe7af4152131989ed65f0ad7da022f31>

  24 packages skipped due to time constraints:

- linuxPackages-libre.virtualbox
- linuxPackages.virtualbox (linuxPackages_5_10.virtualbox)
- linuxPackages_4_14.virtualbox
- linuxPackages_4_19.virtualbox
- linuxPackages_4_4.virtualbox
- linuxPackages_4_9.virtualbox
- linuxPackages_5_12.virtualbox (linuxPackages_latest.virtualbox)
- linuxPackages_5_13.virtualbox
- linuxPackages_5_4.virtualbox
- linuxPackages_hardened.virtualbox
- ...

  19 packages built successfully:

- alpine-make-vm-image
- cloud-init
- cloud-utils
- cot (python38Packages.cot)
- diffoscope
- libguestfs
- open-watcom-bin
- out-of-tree
- python38Packages.guestfs
- python39Packages.cot
- python39Packages.guestfs
- qemu
- qemu-utils
- qemu_kvm
- qemu_test
- qemu_xen (qemu_xen_4_10)
- qemu_xen-light (qemu_xen_4_10-light)
- solo5
- vagrant

  3 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/virtualization/qemu/default.nix:57:3:
```
   |
57 |   buildInputs =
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
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/virtualization/qemu/utils.nix:11:3:
```
   |
11 |   installPhase = ''
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 130578` at 733fbba5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- qemu_xen
- qemu_xen-light
- qemu_xen_4_10
- qemu_xen_4_10-light

  1 package skipped due to time constraints:

- qemu_full

  18 packages built successfully:

- alpine-make-vm-image
- aqemu
- cloud-init
- cloud-utils
- cot (python38Packages.cot)
- libguestfs
- multibootusb
- out-of-tree
- python38Packages.guestfs
- python39Packages.cot
- python39Packages.guestfs
- qemu
- qemu-utils
- qemu_kvm
- qemu_test
- qtemu
- solo5
- vagrant
