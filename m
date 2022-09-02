From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: locale not found at init
Date: Fri, 02 Sep 2022 11:12:56 +0000
Message-ID: <188998.c1235372391@nixpkgs.nixlore.dev>
In-Reply-To: <188998@nixpkgs.nixlore.dev>
References: <188998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188998#issuecomment-1235372391
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got this, too since yesterday or so. And ever since it occurred, unless I select an unaffected older generation in the boot manager, **I cannot unlock the disk encryption**. I suspect that problem is related, as I have a non-`en-US` keyboard layout and use some non-`en-US` characters in my disk encryption passphrase and as exactly those system generations that give the error message about `locale` not being found are affected.

![photo of of screen output after several unsuccessful attempts of entering passphrase](https://user-images.githubusercontent.com/97746/188125356-f78372fa-25b1-4de4-9ceb-7d159111d912.png)
transcript:
```
[    0.124612] x86/cpu: SGX disabled by BIOS.

<<< NixOS Stage 1 >>>

loading module btrfs...
loading module dm_mod...
running udev...
Starting version 251.4
/init: line 267: locale: not found
Passphrase for /dev/disk/by-uuid/33d33ef7-7008-40d2-aa04-e3a1bcfcd7ad:
Verifying passphrase for /dev/disk/by-uuid/33d33ef7-7008-40d2-aa04-e3a1bcfcd7ad...No key available with this passphrase.
 - failrue
Passphrase for /dev/disk/by-uuid/33d33ef7-7008-40d2-aa04-e3a1bcfcd7ad:
Verifying passphrase for /dev/disk/by-uuid/33d33ef7-7008-40d2-aa04-e3a1bcfcd7ad...No key available with this passphrase.
 - failrue
Passphrase for /dev/disk/by-uuid/33d33ef7-7008-40d2-aa04-e3a1bcfcd7ad:
Verifying passphrase for /dev/disk/by-uuid/33d33ef7-7008-40d2-aa04-e3a1bcfcd7ad...No key available with this passphrase.
 - failrue
Passphrase for /dev/disk/by-uuid/33d33ef7-7008-40d2-aa04-e3a1bcfcd7ad: _
```
`nix-shell -p nix-info --run "nix-info -m"` (on a generation where I can still unlock the disk encryption)
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.61, NixOS, 22.11 (Raccoon), 22.11pre402413.a7855f2235a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nixos"`
 - channels(das-g): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Potentially relevant sections of my `/etc/nixos/configuration.nix`:
```nix
{ config, lib, pkgs, ... }:

{
  # …

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Disk encryption
  boot.initrd.luks.devices = {
    nixos-enc = {
      device = "/dev/disk/by-uuid/33d33ef7-7008-40d2-aa04-e3a1bcfcd7ad";
      preLVM = true;
    };
  };

  # …

  # Select internationalisation properties.
  console.keyMap = "de_CH-latin1";
  i18n = {
  #   consoleFont = "Lat2-Terminus16";
    defaultLocale = "de_CH.UTF-8";
  };

  # …

  # Enable the X11 windowing system.
  services.xserver.enable = true;
  services.xserver.layout = "ch,de";
  services.xserver.xkbOptions = "eurosign:e";

  # …
}
```
