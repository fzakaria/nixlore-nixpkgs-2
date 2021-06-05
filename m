From: "iwanb" <iwanb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi device tree overlays do not apply on 21.05
Date: Sat, 05 Jun 2021 17:26:16 +0000
Message-ID: <125354.c855270110@nixpkgs.nixlore.dev>
In-Reply-To: <125354@nixpkgs.nixlore.dev>
References: <125354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125354#issuecomment-855270110
X-GitHub-Login: iwanb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also been facing this issue. Could it be a bug in the RPI firmware as the RPI3 has this compatible string (boot/bcm2710-rpi-3-b.dtb):
```
compatible = "raspberrypi,3-model-b\0brcm,bcm2837";
```
while most overlays use:
```
compatible = "brcm,bcm2835";
```
AFAIK the RPI3 is also compatible with bcm2835, so I would expect it to be in the compatible string of `boot/bcm2710-rpi-3-b.dtb` (and all RPI < 4).
