From: "berdario" <berdario@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_doesn=E2=80=99t_boot:_symbol_grub=5Fis=5Fshim=5Flock?= =?utf-8?q?=5Fenabled_not_found?=
Date: Mon, 25 Mar 2024 12:36:03 +0000
Message-ID: <243026.c2017906318@nixpkgs.nixlore.dev>
In-Reply-To: <243026@nixpkgs.nixlore.dev>
References: <243026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243026#issuecomment-2017906318
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also been affected by this, when upgrading from 23.05 to 23.11. This is on a Thinkpad t440s, not a RPi.

IIRC, I installed Nixos on this machine via NIXOS_LUSTRATE several years ago, which is why I had an already existing dual boot setup with Grub and a separate /boot

The boot specific configuration in my /etc/nixos/configuration.nix included:

```
  boot.loader.efi.canTouchEfiVariables = false;

  boot.loader.grub.efiInstallAsRemovable = true;
  boot.loader.efi.efiSysMountPoint = "/boot/efi";

  boot.loader.grub.device = "nodev";
  boot.loader.grub.efiSupport            = true;
```

(and a `boot.loader.grub.extraEntries` for the Windows dual boot).

Since it seems that gummiboot/systemd-boot is arguably simpler, and sometimes recommended. I followed n8henrie's steps in the [Discourse thread](https://discourse.nixos.org/t/pi4-broken-on-23-11-uefi-zfs-root/36375/6?u=berdario), to switch away from Grub, I deleted all of the above configuration, and changed `fileSystems."/boot/efi" =` to `fileSystems."/boot" =` in hardware-configuration.nix

Now everything seems to work as expected. I also took the opportunity to clean up a bunch of cruft in the ESP, the efi boot entries and also the whole of the old /boot partition (now that [support for XBOOTLDR landed](https://github.com/NixOS/nixpkgs/pull/285401) recently, I'll consider using it with systemd-boot after I'll upgrade to 24.05, but for now I have enough space)
