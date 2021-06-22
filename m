From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild --install-bootloader does not add an efi boot entry
Date: Tue, 22 Jun 2021 20:34:00 +0000
Message-ID: <127827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127827
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I had to do a bios upgrade and my EFI boot entries and boot order were cleared.

Using a spare usb key with nixos, I booted into systemd-boot through refind.

I then tried to reinstall the bootloader with `nixos-rebuild --install-bootloader ....` but it did not work.

**edit**: excerpt from my config
``` nix
{
  boot.loader = {
    timeout = 10;
    efi = {
      canTouchEfiVariables = true;
      efiSysMountPoint = "/boot/efi";
    };
    systemd-boot = {
      enable = true;
      editor = true;
      consoleMode = "auto";
    };
  };
}
```
I then tracked down what I assume was the problem:

https://github.com/NixOS/nixpkgs/blob/2136e90fa39c2cfc5ec48e67315be4e08c741493/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py#L206-L222

For some reason, even when using the `install-bootloader`, `bootctl install` is never called.
``` sh-session
$ sudo strace -f -e execve nixos-rebuild --install-bootloader switch --flake ~/dotfiles -v -L 2>&1 | grep bootctl
[pid 70140] execve("/nix/store/ss3pnkjknb8bc9ljdyy9wn00n0y7bxhp-systemd-247.6/bin/bootctl", ["/nix/store/ss3pnkjknb8bc9ljdyy9w"..., "--version"], 0x7fff6dae38b0 /* 36 vars */) = 0
[pid 70141] execve("/nix/store/ss3pnkjknb8bc9ljdyy9wn00n0y7bxhp-systemd-247.6/bin/bootctl", ["/nix/store/ss3pnkjknb8bc9ljdyy9w"..., "--path=/boot/efi", "status"], 0x7fff6dae38b0 /* 36 vars */) = 0
```
``` sh-session
$ efibootmgr -v
BootCurrent: 0006
Timeout: 1 seconds
BootOrder: 0000,0006,0003,0004,0005
Boot0000* Windows Boot Manager	HD(1,GPT,c704235b-4cb8-bc4c-b519-4d738078be4b,0x800,0x142000)/File(\EFI\MICROSOFT\BOOT\BOOTMGFW.EFI)WINDOWS
Boot0003* HDD ...
Boot0004* SSD ...
Boot0005* USB .....
Boot0006* UEFI: USB ....
```
I had to use `bootctl install` manually to resolve the issue.

**To Reproduce**
``` sh-session
$ efibootmgr -v | grep -i linux
Boot0001* Linux Boot Manager	HD(1,GPT,c704235b-4cb8-bc4c-b519-4d738078be4b,0x800,0x142000)/File(\EFI\systemd\systemd-bootx64.efi)
# Delete the Linux entry if present
$ efibootmgr -B -b 0001

$ nixos-rebuild --install-bootloader ......

$ efibootmgr -v | grep -i linux
<nothing>
```
**Expected behavior**

I expect a boot entry to be present
``` sh-session
$ efibootmgr -v | grep -i linux
Boot0001* Linux Boot Manager	HD(1,GPT,c704235b-4cb8-bc4c-b519-4d738078be4b,0x800,0x142000)/File(\EFI\systemd\systemd-bootx64.efi)
```
**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

**Metadata**
``` sh-session
$ nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.12.9-zen1, NixOS, 21.11.20210613.6aa2bb6 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210601_5985b8b`
 - channels(root): `""`
 - channels(nicolas): `""`
 - nixpkgs: `/nix/store/d5yawhdysxikaf01cf2kd9ngz4i9ahj8-s9kqqhxvs8234vznjjp5961x47apc5nw-source`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/127827
