From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: 7.0.0 -> 7.3.0
Date: Fri, 07 May 2021 00:54:52 +0000
Message-ID: <121965.c833980141@nixpkgs.nixlore.dev>
In-Reply-To: <121965@nixpkgs.nixlore.dev>
References: <121965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121965#issuecomment-833980141
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121965` at bacc8046 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- nixopsUnstable <https://gist.github.com/bc8665fec26b50d1082414f37dcd6400>
- rubyPackages_3_0.ruby-libvirt <https://gist.github.com/639cca32c7dab2cb90a47d523e5c7563>

  28 packages built successfully:

- collectd
- collectd-data
- docker-machine-kvm
- docker-machine-kvm2
- gnome3.gnome-boxes
- haskellPackages.libvirt-hs
- libguestfs
- libvirt
- libvirt-glib
- libvmi
- minikube
- minishift
- perl530Packages.SysVirt
- perl532Packages.SysVirt
- python38Packages.guestfs
- python38Packages.libvirt
- python39Packages.guestfs
- python39Packages.libvirt
- rubyPackages.ruby-libvirt (rubyPackages_2_6.ruby-libvirt)
- rubyPackages_2_7.ruby-libvirt
- terraform-full
- terraform-providers.libvirt
- vagrant
- virt-manager
- virt-manager-qt
- virt-top
- virt-viewer
- virtlyst

  7 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

util-linux is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/libvirt/default.nix:63:3:
```
   |
63 |   buildInputs = [
   |   ^
```
- warning: meson-cmake <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/meson-cmake.md>

Meson uses CMake as a fallback dependency resolution method and it likely is not necessary here. The message about cmake not being found is purely informational.

Near pkgs/development/libraries/libvirt/default.nix:55:3:
```
   |
55 |   nativeBuildInputs = [
   |   ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/libraries/libvirt/default.nix:2:32:
```
  |
2 | , makeWrapper, autoreconfHook, fetchpatch
  |                                ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl2` is a deprecated license, please check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/libvirt/default.nix:25:5:
```
   |
25 |     license = licenses.lgpl2;
   |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

pkg-config is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/libvirt/default.nix:63:3:
```
   |
63 |   buildInputs = [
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
Near pkgs/development/libraries/libvirt/default.nix:52:5:
```
   |
52 |     ./0001-meson-patch-in-an-install-prefix-for-building-on-nix.patch
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 121965` at bacc8046 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- libvmi

  1 package failed to build:

- nixopsUnstable <https://gist.github.com/1a550a13ea95903950c238b271e14261>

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
