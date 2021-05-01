From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 5.2.0 -> 6.0.0; adopt; broaden platforms
Date: Sat, 01 May 2021 01:50:12 +0000
Message-ID: <121342.c830486441@nixpkgs.nixlore.dev>
In-Reply-To: <121342@nixpkgs.nixlore.dev>
References: <121342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121342#issuecomment-830486441
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121342` at 471cc3ec run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- aqemu
- linuxPackages-libre.virtualbox
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox
- linuxPackages_latest-libre.virtualbox
- multibootusb

  2 packages failed to build:

- qemu_xen <https://gist.github.com/d1e460c8b15a594d23b43d71ae7f09a9> (qemu_xen_4_10)
- qemu_xen-light <https://gist.github.com/1f2c4aae3d02c48dabfd3b9a87b82c2a> (qemu_xen_4_10-light)

  34 packages skipped due to time constraints:

- alpine-make-vm-image
- cloud-init
- cloud-utils
- cot (python38Packages.cot)
- libguestfs
- linuxPackages.virtualbox (linuxPackages_5_10.virtualbox)
- linuxPackages_4_14.virtualbox
- linuxPackages_4_19.virtualbox
- linuxPackages_4_4.virtualbox
- linuxPackages_4_9.virtualbox
- ...

  1 package built successfully:

- qemu_kvm

  2 suggestions:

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

Near pkgs/applications/virtualization/qemu/default.nix:56:3:
```
   |
56 |   buildInputs =
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 121342` at 471cc3ec run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- aqemu
- multibootusb
- qemu_xen
- qemu_xen-light
- qemu_xen_4_10
- qemu_xen_4_10-light

  15 packages skipped due to time constraints:

- alpine-make-vm-image
- cloud-init
- cloud-utils
- cot (python38Packages.cot)
- libguestfs
- out-of-tree
- python38Packages.guestfs
- python39Packages.cot
- python39Packages.guestfs
- qemu_full
- ...

  2 packages built successfully:

- qemu
- qemu-utils
