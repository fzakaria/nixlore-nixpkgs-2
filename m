From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: 7.0.0 -> 7.2.0
Date: Tue, 27 Apr 2021 06:12:18 +0000
Message-ID: <120819.c827341012@nixpkgs.nixlore.dev>
In-Reply-To: <120819@nixpkgs.nixlore.dev>
References: <120819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120819#issuecomment-827341012
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120819` at fe455b15 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- libvmi

  1 package failed to build:

- nixopsUnstable <https://gist.github.com/31560d36debb770700e63e4e8a33599f>

  24 packages built successfully:

- collectd
- collectd-data
- docker-machine-kvm
- docker-machine-kvm2
- gnome3.gnome-boxes
- haskellPackages.libvirt-hs
- libguestfs
- libvirt
- libvirt-glib
- minikube
- minishift
- perl530Packages.SysVirt
- perl532Packages.SysVirt
- python38Packages.guestfs
- python38Packages.libvirt
- python39Packages.guestfs
- python39Packages.libvirt
- terraform-full
- terraform-providers.libvirt
- vagrant
- virt-manager
- virt-manager-qt
- virt-top
- virt-viewer

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl2` is a deprecated license, please check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/libvirt/default.nix:25:5:
```
   |
25 |     license = licenses.lgpl2;
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 120819` at fe455b15 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- libvmi <https://gist.github.com/5c3f895a104f984d0ea94c6a765eaa76>
- nixopsUnstable <https://gist.github.com/b5fcd96c092fe1d88147f74c83b06f15>
- rubyPackages_3_0.ruby-libvirt <https://gist.github.com/71b8ce573cfc8a36ddce6c33db433fa6>

  4 packages skipped due to time constraints:

- libguestfs
- python38Packages.guestfs
- python39Packages.guestfs
- vagrant

  23 packages built successfully:

- collectd
- collectd-data
- docker-machine-kvm
- docker-machine-kvm2
- gnome3.gnome-boxes
- haskellPackages.libvirt-hs
- libvirt
- libvirt-glib
- minikube
- minishift
- perl530Packages.SysVirt
- perl532Packages.SysVirt
- python38Packages.libvirt
- python39Packages.libvirt
- rubyPackages.ruby-libvirt (rubyPackages_2_6.ruby-libvirt)
- rubyPackages_2_7.ruby-libvirt
- terraform-full
- terraform-providers.libvirt
- virt-manager
- virt-manager-qt
- virt-top
- virt-viewer
- virtlyst

  7 suggestions:

- warning: meson-cmake <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/meson-cmake.md>

Meson uses CMake as a fallback dependency resolution method and it likely is not necessary here. The message about cmake not being found is purely informational.

Near pkgs/development/libraries/libvirt/default.nix:54:3:
```
   |
54 |   nativeBuildInputs = [
   |   ^
```
- warning: unused-argument

Unused argument: `autoreconfHook`.
Near pkgs/development/libraries/libvirt/default.nix:2:16:
```
  |
2 | , makeWrapper, autoreconfHook, fetchpatch
  |                ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/libvirt/default.nix:51:5:
```
   |
51 |     ./0001-meson-patch-in-an-install-prefix-for-building-on-nix.patch
   |     ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/libraries/libvirt/default.nix:2:32:
```
  |
2 | , makeWrapper, autoreconfHook, fetchpatch
  |                                ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

util-linux is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/libvirt/default.nix:62:3:
```
   |
62 |   buildInputs = [
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

pkg-config is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/libvirt/default.nix:62:3:
```
   |
62 |   buildInputs = [
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl2` is a deprecated license, please check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/libvirt/default.nix:25:5:
```
   |
25 |     license = licenses.lgpl2;
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
