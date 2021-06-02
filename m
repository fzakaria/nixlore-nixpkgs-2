From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi device tree overlays do not apply on 21.05
Date: Wed, 02 Jun 2021 13:29:07 +0000
Message-ID: <125354.c853028518@nixpkgs.nixlore.dev>
In-Reply-To: <125354@nixpkgs.nixlore.dev>
References: <125354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125354#issuecomment-853028518
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be a problem with the compat string...

```
$ fdtget -t s nixos/lqf1bm3m39i9q1z6agrbr0m3xik4mpr1-device-tree-overlays/broadcom/bcm2710-rpi-3-b-plus.dtb / compatible
raspberrypi,3-model-b-plus brcm,bcm2837  # from the extlinux.conf files
$ dtbCompat="raspberrypi,3-model-b-plus brcm,bcm2837"
$ overlayCompat="raspberrypi,rpi-poe-fan"
$ if [[ "$dtbCompat" =~ "$overlayCompat" ]]; then  # from pkgs/os-specific/linux/device-tree/default.nix
> echo ok
> else
> echo fail
> fi
fail
```
