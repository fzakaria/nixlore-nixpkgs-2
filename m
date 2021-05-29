From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos: Booting form LVM/LUKS fails with "failed to alloc_cipher" and "crypt: unknown target type" after upgrade
Date: Sat, 29 May 2021 21:42:57 +0000
Message-ID: <124902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124902
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
NixOS fails to boot from LUKS/LVM with GRUB2 after moving to `release-21.05` branch.

**To Reproduce**
Steps to reproduce the behavior:
1. Update the system to 21.05.
2. Reboot.

**Expected behavior**
Stage 1 succeeds and goes to stage 2. OS boots afterwards.

**Screenshots**
![](https://i.postimg.cc/Ls9K91gG/IMG-20210529-233349.jpg)

**Additional context**
Here is the [configuration](https://git.sr.ht/~azahi/nixfiles/tree/72cc7f0ef1c92dfd3d11ed70a0126f2ce8485a01/item/configurations/curumo.nix#L33-79) that was used to build the system.

My wild guess would be that the issue here is with device-mapper or/and systemd as the log suggested.

Apart from missing iwlwifi firmware I can boot to the 20.09 configuration without any other problems. Loading from live USB, cleaning `/boot` directory and re-running `nixos-rebuild switch` didn't help.

**Metadata**
_Note: currently booted to the latest available 20.09 configuration._
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.119, NixOS, 20.09.20210528.85960be (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210503_6d2553a`
 - channels(azahi): `"home-manager-20.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/124902
