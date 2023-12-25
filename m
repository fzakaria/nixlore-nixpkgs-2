From: "gernotfeichter" <gernotfeichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Mon, 25 Dec 2023 21:14:27 +0000
Message-ID: <257525.c1869119413@nixpkgs.nixlore.dev>
In-Reply-To: <257525@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#issuecomment-1869119413
X-GitHub-Login: gernotfeichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First, thanks for all the effort that must have gone into this!

Unfortunately I'm still struggling to get this working.

Sry for reusing the thread but I guess all the experts are here and I feel many non-experts would appreciate some more guidance here ;)

I would like my **tang server to unlock my LUKS device (setup via standard nix-os ui installer - full disk encryption)**.

Things I tried so far...

# Approach via clevis luks bind
```
sudo clevis luks bind -d /dev/sda2 tang "{\"url\":\"${TANG_URL}\"}"
```
This creates an entry in the LUKS header such that `sudo cryptsetup luksDump /dev/sda2` actually shows a new slot. While this approach is not documented, I think I used that approach successfully on non-nixos instances and feels "right".

Outcome: Nothing happens -> The password prompt still shows up, nothing regarding clevis is logged.

Could it be that what I want is still not possible and this issue status is actually still correct (OPEN atm.): https://github.com/NixOS/nixpkgs/issues/121636

I think people are also curious on that thread as well...

# Approach via secretFile - JWE

[Clevis.md](https://github.com/NixOS/nixpkgs/blob/18730a04b01b0b723226ab6a5236dc78a3d44ab6/nixos/modules/system/boot/clevis.md?plain=1) actually only mentions a `clevis encrypt tang` snippet. I assumed it could make sense that it was implemented in a way that the actual passphrase is tang-encrypted, so I tried obtaining a jwe via specifying my LUKS passphrase as input to said command (along with the URL to the TANG server of course) and then referencing that keyFile in my hardware-configuration.nix.

Outcome: Boot Log shows `No key available with this passphrase`.

Whole boot log - see
![screenshot_boot_log](https://github.com/NixOS/nixpkgs/assets/23199375/dae71254-bc02-49ff-b28c-f113e2878622)

## My nix configs (used for both approaches)

Only the secretFile is different and only enabled in the latter approach!

hardware-configuration.nix

...shortened to relevant parts. I learned you should not alter that file because it could be overwritten in the future - but should not make a difference - a module is a module?!
```
  boot.initrd.availableKernelModules = [ "xhci_pci" "ehci_pci" "ahci" "usb_storage" "sd_mod" "sr_mod" "r8169" "iwlwifi" ];  # some kernel modules required for networking in initrd, the latter two I obtained by running `lspci -v | grep -iA8 'network\|ethernet' | grep 'Kernel modules'`

  fileSystems."/" =
    { device = "/dev/disk/by-uuid/8bab4a62-e773-4faa-abc0-003d57c4b4d4";
      fsType = "ext4";
    };

  boot.initrd.luks.devices."luks-f0675919-6bf4-4886-a68e-1c1f61036d34".device = "/dev/disk/by-uuid/f0675919-6bf4-4886-a68e-1c1f61036d34";

  fileSystems."/boot" =
    { device = "/dev/disk/by-uuid/52DB-C8DE";
      fsType = "vfat";
    };

  boot.initrd.network.enable = true;
  boot.initrd.network.udhcpc.enable = true;
  boot.initrd.clevis.enable = true;
  boot.initrd.clevis.useTang = true;
  boot.initrd.clevis.devices."luks-f0675919-6bf4-4886-a68e-1c1f61036d34".secretFile = ./luks-f0675919-6bf4-4886-a68e-1c1f61036d34.jwe;
```
Any help or hint appreciated!

UPDATE: it works now, not 100% what was the problem though.

PS: snippet for creating the .jwe file (fill out stuff in `<brackets>`):
```
echo -n '<your luks passphrase>' | clevis encrypt tang '{"url": "http://<your tang server>:<your tang port>"}' > test.jwe
```
