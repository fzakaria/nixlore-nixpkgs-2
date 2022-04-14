From: "mrpink76" <mrpink76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild fails on Raspberry Pi 3 B
Date: Thu, 14 Apr 2022 13:07:29 +0000
Message-ID: <167181.c1099167454@nixpkgs.nixlore.dev>
In-Reply-To: <167181@nixpkgs.nixlore.dev>
References: <167181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167181#issuecomment-1099167454
X-GitHub-Login: mrpink76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First I tried using an image from a few days ago:

1. ```nixos-rebuild dry-activate --upgrade```

This caused an out of memory exception.

I then tried to use the latest image:

I've just tried the following:

1. Download SD image from https://hydra.nixos.org/build/173637666
   (nixos-sd-image-21.11.337040.a62ce97f92b-aarch64-linux.img.zst)
2. Written image to SD card and booted the Raspberry Pi 3 B
3. ```sudo -i```
5. ```nixos-generate-config```
6. ```nixos-rebuild dry-activate --upgrade```

This did work, but I guess there were nothing to upgrade.

I have a feeling that the problem is that the pi has too little memory and that the downloaded image does not provide a swap partition (or swap file). Will try to add a swap file and see if that works better.
