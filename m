From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: initrd.secrets of previous generations prevent to switch to new generation
Date: Sat, 27 Feb 2021 21:21:48 +0000
Message-ID: <114594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114594
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have a FDE with luks. Grub prompts me for my passphrase, reads /boot, and then linux boots. To type my passphrase only once, my luks partition can also be opened by a keyfile:
```
initrd.secrets = {
      "/key" = "/boot/custom/key";
    };
    initrd.luks.devices = {
      cleartext = {
        device="/dev/disk/by-uuid/fc78a593-1003-4542-94b5-a12bd668720d";
        keyFile="/key";
        fallbackToPassword=true;
      };
```
This keyfile is optional.

I accidentally wiped /boot and had to recreate a keyfile. For some reason I put the new keyfile at a different path, but then I could not switch to the new generation, because grub could only be installed if the keyfile of old generations was available as well. I was forced to copy the keyfile at the old location as well to switch. In this case the two files are interchangeable, to it does not harm, but in some other situation, if a secret is irrevocably lost, there should be a way to ignore the missing secret, even if this makes generations unbootable.

### Steps to reproduce
Create `/boot/foo`
Switch to a generation with `initrd.secrets."/filename" = "/boot/foo"`
Move `/boot/foo` to `/boot/bar`
Switch to a generation with `initrd.secrets."/filename" = "/boot/bar"`

Switching fails because it requires both `/boot/foo` and `/boot/bar`.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.16, NixOS, 20.09.2750.85abeab48b5 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.2750.85abeab48b5, nixos-hardware, nixos-unstable-21.03pre265961.891f607d530"`
 - channels(symphorien): `"home-manager-20.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Related to https://github.com/NixOS/nixpkgs/issues/101462

---
GitHub: https://github.com/NixOS/nixpkgs/issues/114594
