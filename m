From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: fix build on darwin
Date: Mon, 13 Sep 2021 13:03:48 +0000
Message-ID: <137644.c918168296@nixpkgs.nixlore.dev>
In-Reply-To: <137644@nixpkgs.nixlore.dev>
References: <137644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137644#issuecomment-918168296
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137644` at d8bb5e42 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- collectd
- collectd-data
- libvmi

  26 packages built successfully:

- docker-machine-kvm
- docker-machine-kvm2
- gnome.gnome-boxes
- haskellPackages.libvirt-hs
- libguestfs
- libvirt
- libvirt-glib
- minikube
- minishift
- nixopsUnstable
- perl532Packages.SysVirt
- perl534Packages.SysVirt
- python38Packages.guestfs
- python38Packages.libvirt
- python39Packages.guestfs
- python39Packages.libvirt
- rubyPackages.ruby-libvirt (rubyPackages_2_7.ruby-libvirt)
- rubyPackages_2_6.ruby-libvirt
- rubyPackages_3_0.ruby-libvirt
- terraform-full
- terraform-providers.libvirt
- vagrant
- virt-manager
- virt-manager-qt
- virt-top
- virt-viewer

--------

Result of `nixpkgs-review pr 137644` at d8bb5e42 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  31 packages built successfully:

- collectd
- collectd-data
- diffoscope
- docker-machine-kvm
- docker-machine-kvm2
- gnome.gnome-boxes
- haskellPackages.libvirt-hs
- libguestfs
- libvirt
- libvirt-glib
- libvmi
- minikube
- minishift
- nixopsUnstable
- perl532Packages.SysVirt
- perl534Packages.SysVirt
- python38Packages.guestfs
- python38Packages.libvirt
- python39Packages.guestfs
- python39Packages.libvirt
- rubyPackages.ruby-libvirt (rubyPackages_2_7.ruby-libvirt)
- rubyPackages_2_6.ruby-libvirt
- rubyPackages_3_0.ruby-libvirt
- terraform-full
- terraform-providers.libvirt
- vagrant
- virt-manager
- virt-manager-qt
- virt-top
- virt-viewer
- virtlyst

  7 suggestions:

- warning: unused-argument

Unused argument: `autoreconfHook`.
Near pkgs/development/libraries/libvirt/default.nix:6:3:
```
  |
6 | , autoreconfHook
  |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

util-linux is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/libvirt/default.nix:123:3:
```
    |
123 |   buildInputs = [
    |   ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/libraries/libvirt/default.nix:7:3:
```
  |
7 | , fetchpatch
  |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/libvirt/default.nix:107:5:
```
    |
107 |     ./0002-meson-patch-ch-install-prefix.patch
    |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

pkg-config is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/libvirt/default.nix:123:3:
```
    |
123 |   buildInputs = [
    |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/libvirt/default.nix:106:5:
```
    |
106 |     ./0001-meson-patch-in-an-install-prefix-for-building-on-nix.patch
    |     ^
```
- warning: meson-cmake <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/meson-cmake.md>

Meson uses CMake as a fallback dependency resolution method and it likely is not necessary here. The message about cmake not being found is purely informational.

Near pkgs/development/libraries/libvirt/default.nix:110:3:
```
    |
110 |   nativeBuildInputs = [
    |   ^
```
