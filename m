From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/grub: can only be installed into an EFI partition mounted /boot
Date: Wed, 23 Nov 2022 10:22:48 +0000
Message-ID: <202036.c1324834157@nixpkgs.nixlore.dev>
In-Reply-To: <202036@nixpkgs.nixlore.dev>
References: <202036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202036#issuecomment-1324834157
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure I understand the issue but with this config
```
  boot.loader.grub.mirroredBoots = with config.boot.loader;
    lib.mkForce
      [ { path = "/nix/state/booloader";
          devices = if grub.device != "" then [ grub.device ] else grub.devices;
          inherit (config.boot.loader.efi) efiSysMountPoint;
        }
      ];
```
I have the ESP mounted over at `/efi` and the bootloader files in `/nix/state/bootloader`, no `/boot` anywhere.
