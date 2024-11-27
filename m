From: "jecaro" <jecaro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 5 support
Date: Wed, 27 Nov 2024 08:07:57 +0000
Message-ID: <260754.c2503190096@nixpkgs.nixlore.dev>
In-Reply-To: <260754@nixpkgs.nixlore.dev>
References: <260754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-2503190096
X-GitHub-Login: jecaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gk5885 you're almost there.

This is the steps I followed to boot from the NVMe:
- boot Raspberry PI OS from an SD card
- change the boot order (see [this page](https://www.raspberrypi.com/documentation/computers/raspberry-pi.html#raspberry-pi-bootloader-configuration)). I put `BOOT_ORDER=0xf461` which should try the SD card first, then NVMe, then USB (read right to left). I also added `PCIE_PROBE=1` but I can't really remember why
- write the nixos image to the NVMe. I've used `rpi-imager` but it should work with `dd` just as well
- shutdown the pi, remove the card

Turn it on. It should now boot the image you just wrote on the NVMe.
