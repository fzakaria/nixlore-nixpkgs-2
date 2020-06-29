From: "573" <573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: When building with nixpkgs/nixos/modules/installer/cd-dvd/sd-image-aarch64.nix via binfmt host's systemctl not found
Date: Mon, 29 Jun 2020 09:05:54 +0000
Message-ID: <91754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91754
X-GitHub-Login: 573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I want to build an aarch64 sdcard image based upon nixpkgs/nixos/modules/installer/cd-dvd/sd-image-aarch64.nix on an x64 host running arch linux via binfmt wrapper. See a [log here](http://ix.io/2qt1).

**To Reproduce**
Steps to reproduce the behavior:
1. Install host's binaries, see https://wiki.archlinux.org/index.php/QEMU#Chrooting_into_arm/arm64_environment_from_x86_64
2. create minimal sd-image.nix, see https://rbf.dev/blog/2020/05/custom-nixos-build-for-raspberry-pis/
3. run `nix-build '<nixpkgs/nixos>' -A config.system.build.sdImage --option system aarch64-linux --option sandbox false -I nixos-config=sd-image.nix`

**Expected behavior**
sdcard image is built, i. e. `/nix/store/***-aarch64-linux.img`.

**Additional context**
When I manually link the host's systemctl binary to the path expected by nix-build the latter succeeds, i. e. `ln -s $(which systemctl) /run/current-system/systemd/bin/systemctl`.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.6-arch1-1, Arch Linux, noversion`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixpkgs-20.09pre226586.571212eb839"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91754
