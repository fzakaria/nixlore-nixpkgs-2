From: "LHurttila" <LHurttila@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ```nixos-rebuild test``` with ```users.mutableUsers = false;``` erases user and root credentials permanently
Date: Sun, 20 Feb 2022 14:43:30 +0000
Message-ID: <161072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161072
X-GitHub-Login: LHurttila
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Using ```nixos-rebuild test``` with  ```users.mutableUsers = false;``` in the configuration being tested erases root and user credentials even after reboot and prevents logging in. Booting to previous generations doesn't solve the issue.

### Steps To Reproduce
Steps to reproduce the behavior:
1. If you want to avoid the recovery hassle below, it's probably wise to try reproducing the issue on a vm first.
2. Clone https://github.com/mitchellh/nixos-config/tree/a50d0422b340067e02c78ecd273cbd97168d0755
2. Read the additional context below
3. Run sudo NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nixos-rebuild test --flake ".#vm-intel"

### Expected behavior
Reboot after the command in question should return the system to exactly the same state it was before. Previous system generations should not be affected either.

### Additional context
I came across the issue while modifying https://github.com/mitchellh/nixos-config/tree/a50d0422b340067e02c78ecd273cbd97168d0755 for my personal use. I can't recall all the modifications but I had removed most of the vm related configuration, changed the user, removed the hashedPassword and replaced it with a plain text one for testing. 

The exact command I used was ```NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nixos-rebuild test --flake ".#workstation"``` but using vm-intel here instead of workstation should make reproducing the issue simpler. If reproducing doesn't work I can post the whole modified configuration to my own repo and link it here. 

Tbh I'm not even sure if this is a bug or a feature but if it's a feature at least a warning should be included next to ```nixos-rebuild test``` command in the Nixos manual.

### Recovery
1. Using eg. an install usb, run the Nixos installer (I used debug mode)
2. Mount the root and boot partitions of the affected system
3. Run ```sudo chroot /mnt /nix/var/nix/profiles/system/activate```
4. Run ```sudo chroot /mnt /run/current-system/sw/bin/bash```
5. Set root and user passwords with ```passwd```
6. Run ```exit``` and ```reboot```

### Notify maintainers
Couldn't find `meta.maintainers` list and latest edits to https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh don't seem relevant so I'm pinging @jonringer, @thiagokokada and @chvp. Hope you don't mind.

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.98, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0pre20220127_558c4ee`
 - channels(lasse): `""`
 - channels(root): `"home-manager, nixos-22.05pre352272.c5051e2b5fe"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/161072
