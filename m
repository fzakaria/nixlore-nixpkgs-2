From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zfs-kernel: fix strip in cross-compilation
Date: Fri, 29 Oct 2021 02:40:56 +0000
Message-ID: <143539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143539
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fix https://github.com/NixOS/nixpkgs/pull/141942#issuecomment-954301443
```
$ nix build .#nixosConfigurations.nixos.config.boot.kernelPackages.zfs

$ du -hc $(readlink -e result)/**/*.ko*
5,0K    /nix/store/56ah9x6xr7g9gy8j03b2xwfjxclr640x-zfs-kernel-2.1.1-5.14.14-armv7l-unknown-linux-gnueabihf/lib/modules/5.14.14/extra/avl/zavl.ko.xz
97K     /nix/store/56ah9x6xr7g9gy8j03b2xwfjxclr640x-zfs-kernel-2.1.1-5.14.14-armv7l-unknown-linux-gnueabihf/lib/modules/5.14.14/extra/icp/icp.ko.xz
61K     /nix/store/56ah9x6xr7g9gy8j03b2xwfjxclr640x-zfs-kernel-2.1.1-5.14.14-armv7l-unknown-linux-gnueabihf/lib/modules/5.14.14/extra/lua/zlua.ko.xz
21K     /nix/store/56ah9x6xr7g9gy8j03b2xwfjxclr640x-zfs-kernel-2.1.1-5.14.14-armv7l-unknown-linux-gnueabihf/lib/modules/5.14.14/extra/nvpair/znvpair.ko.xz
37K     /nix/store/56ah9x6xr7g9gy8j03b2xwfjxclr640x-zfs-kernel-2.1.1-5.14.14-armv7l-unknown-linux-gnueabihf/lib/modules/5.14.14/extra/spl/spl.ko.xz
33K     /nix/store/56ah9x6xr7g9gy8j03b2xwfjxclr640x-zfs-kernel-2.1.1-5.14.14-armv7l-unknown-linux-gnueabihf/lib/modules/5.14.14/extra/unicode/zunicode.ko.xz
25K     /nix/store/56ah9x6xr7g9gy8j03b2xwfjxclr640x-zfs-kernel-2.1.1-5.14.14-armv7l-unknown-linux-gnueabihf/lib/modules/5.14.14/extra/zcommon/zcommon.ko.xz
809K    /nix/store/56ah9x6xr7g9gy8j03b2xwfjxclr640x-zfs-kernel-2.1.1-5.14.14-armv7l-unknown-linux-gnueabihf/lib/modules/5.14.14/extra/zfs/zfs.ko.xz
157K    /nix/store/56ah9x6xr7g9gy8j03b2xwfjxclr640x-zfs-kernel-2.1.1-5.14.14-armv7l-unknown-linux-gnueabihf/lib/modules/5.14.14/extra/zstd/zzstd.ko.xz
1,3M    total
```
###### Things done
- [X] Use `${stdenv.cc.targetPrefix}strip` instead of `strip`.

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/143539
base-commit: f71ee5bc31a6b435ae6cb3ca65947090d749d1ec
