From: "gk5885" <gk5885@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 5 support
Date: Wed, 27 Nov 2024 22:04:53 +0000
Message-ID: <260754.c2504875580@nixpkgs.nixlore.dev>
In-Reply-To: <260754@nixpkgs.nixlore.dev>
References: <260754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-2504875580
X-GitHub-Login: gk5885
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually got distracted along the way...  I saw the "Pi 5 u-boot devices other than sd-cards (i.e. usb, nvme)." note at the end of the raspberry-pi-nix README, so I figured that I'd see if I could get U-Boot to work before I switched over to the NVMe drive.  Short version: I couldn't.

Adding `raspberry-pi-nix.uboot.enable = true;` got it to restart and give me the U-Boot logo, but nothing happened from there.  [This issue](https://github.com/nix-community/raspberry-pi-nix/issues/13#issuecomment-2111419328) seems to indicate that it _should_ work, but it didn't for me.  🤷  That was all a distraction anyway...

I used `rpi-imager` as @jecaro suggested to write the image to the NVMe SSD.  I already had `BOOT_ORDER=0xf461`, but didn't have `PCIE_PROBE=1`.  @geerlingguy had a [post](https://www.jeffgeerling.com/blog/2023/nvme-ssd-boot-raspberry-pi-5) with a comment that said "`# Add the following line if using a non-HAT+ adapter:`" above that line, so maybe that's why you included it.   I'm using the Pimoroni NVMe base and it worked without it.  Success.

So, to summarize my tests with `rapsberry-pi-nix`:
Raspberry Pi 5, SD card, direct boot: ✅
Raspberry Pi 5, NVMe SSD, direct boot: ✅
Raspberry Pi 5, SD card, U-Boot: ❌
