From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu, runInLinuxVM: fix KVM availability check
Date: Sun, 06 Jun 2021 16:01:34 +0000
Message-ID: <125948.c855421460@nixpkgs.nixlore.dev>
In-Reply-To: <125948@nixpkgs.nixlore.dev>
References: <125948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125948#issuecomment-855421460
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125948` at d22a9ecf run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- qemu_xen
- qemu_xen-light
- qemu_xen_4_10
- qemu_xen_4_10-light

  2 packages skipped due to time constraints:

- multibootusb
- qemu_full

  18 packages built successfully:

- alpine-make-vm-image
- aqemu
- cloud-init
- cloud-utils
- cot (python38Packages.cot)
- gnome.gnome-boxes
- libguestfs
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

--------

Result of `nixpkgs-review pr 125948` at d22a9ecf run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox

  1 package failed to build:

- aqemu <https://gist.github.com/c0ee8de55f16d77710c24410bf57565d>

  25 packages skipped due to time constraints:

- gnome.gnome-boxes
- linuxPackages-libre.virtualbox
- linuxPackages.virtualbox (linuxPackages_5_10.virtualbox)
- linuxPackages_4_14.virtualbox
- linuxPackages_4_19.virtualbox
- linuxPackages_4_4.virtualbox
- linuxPackages_4_9.virtualbox
- linuxPackages_5_11.virtualbox
- linuxPackages_5_12.virtualbox (linuxPackages_latest.virtualbox)
- linuxPackages_5_4.virtualbox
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

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/virtualization/qemu/utils.nix:11:3:
```
   |
11 |   installPhase = ''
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
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/virtualization/qemu/default.nix:57:3:
```
   |
57 |   buildInputs =
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
