From: "t184256" <t184256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: regression: installer ISO is no longer bootable using ventoy after grub update
Date: Sun, 23 Jul 2023 21:40:49 +0000
Message-ID: <245101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245101
X-GitHub-Login: t184256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Installer ISO is no longer bootable under ventoy.
git bisect landed me on a grub update: 163b243c2a1c4ce666d69635a90e4e08cf27d899 grub2: 2.06 -> unstable-2023-07-03

### Steps To Reproduce
Steps to reproduce the behavior:
1. gh repo clone nixpkgs && cd nixpkgs/nixos
2. nix-build -A config.system.build.isoImage -I nixos-config=modules/installer/cd-dvd/installation-cd-minimal.nix default.nix -o iso
3. copy iso/iso/nixos-23.11pre-git-x86_64-linux.iso to a flashdrive with Ventoy (EFI)
4. boot Ventoy using EFI, select copied ISO, select normal boot
5. stare at an underscore-style cursor on a blank screen instead of nixos ISO GRUB

### Expected behavior
Image boots to NixOS grub, then I boot NixOS successfully.

### Additional context
Unfortunately, I'm not a bootloader expert and I don't have further insights =(

### Notify maintainers

@K900 (updater), @samueldr (maintainer)

### Metadata
not applicable

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245101
