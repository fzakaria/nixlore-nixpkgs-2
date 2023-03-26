From: "takov751" <takov751@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to rebuild on Raspberry PI4 b+, caused by `bootloader` related options, after recently upgraded
Date: Sun, 26 Mar 2023 19:52:11 +0000
Message-ID: <173948.c1484204434@nixpkgs.nixlore.dev>
In-Reply-To: <173948@nixpkgs.nixlore.dev>
References: <173948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173948#issuecomment-1484204434
X-GitHub-Login: takov751
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have  solution if you want to edit sd-image on creation. As of 22.05+ nix checks so that only one bootloader enabled. Hence only working as of this moment whats specified in sd-image.nix

In the flake file this way you can specify config.txt changed on creation. 
On live system settings will be different, `boot.raspberrypi` should be used for changing when you run nixos-rebuild . I am still working on it to implement a conditional based nix config for that specific case. 

Here is my solution for building desktop rpi image.

Image roughly ~5GB due to gui
In configuration.nix I even changed uboot src to 2023.01, because in my case both my usb ssd/hdd caused uboot to hang on boot(i'm still waiting to merge this update into nixpkg repo)

https://github.com/takov751/rpi-nixos-PoC

P.S.: I must say doing hardware related changes when it's comes to rpi seems awfully painfull and it's not really nixos issue. It's just generally the raspberrypi way that it's always a bit different.
