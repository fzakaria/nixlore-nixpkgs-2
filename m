From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos logo stretched on isolinux splash screen
Date: Wed, 13 Apr 2022 15:59:33 +0000
Message-ID: <168434.c1098224379@nixpkgs.nixlore.dev>
In-Reply-To: <168434@nixpkgs.nixlore.dev>
References: <168434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168434#issuecomment-1098224379
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. yes, looks similar to other isolinux screenshots. changed
2. custom ISO from https://github.com/NixOS/nixpkgs/pull/161788, but that part is used from standard ISO i guess
3. AMD Radeon RX 6600 XT, but also on every other system (Nvidia, Intel). The screen is 16:9, maybe the image is 4:3 and stretched?

https://github.com/NixOS/nixpkgs/blob/2ddc335e6f32b875e14ad9610101325b306a0add/nixos/modules/system/boot/loader/grub/grub.nix#L432

i suppose it's this file: https://github.com/NixOS/nixos-artwork/blob/master/bootloader/isolinux/bios-boot.png

it is 800x600 (4:3), so we would have to change that file. it will look bad on 4:3 screens then, but they are the minority nowadays. maybe it is possible to not stratch the image and have white borders on the sides that blend over

maybe full hd (1920x1080) would be good, to have a quality image, if technically possible (maybe not)

debian seem to use 16:8 (640x300) https://wiki.debian.org/DebianDesktop/Artwork/Requirements (if that's not outdated)

some ressources:

https://wiki.archlinux.org/title/syslinux#Graphical_boot_menu

https://wiki.syslinux.org/wiki/index.php?title=Menu#MENU_RESOLUTION
https://wiki.syslinux.org/wiki/index.php?title=Menu#MENU_BACKGROUND
https://wiki.syslinux.org/wiki/index.php?title=Common_Problems#Menu_background


>To prevent your final splash image from looking distorted start with an image that perfectly matches the aspect ratio of your screen. For example: if your screen is 16:9, start with an image of size 1366x768 or 1600x900 or 1920x1080 and resize it to 640x480.

Source: https://forum.porteus.org/viewtopic.php?t=4965
