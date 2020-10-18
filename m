From: "lucernae" <lucernae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 B+ can't boot with latest kernel 5.7.19
Date: Sun, 18 Oct 2020 16:52:02 +0000
Message-ID: <97064.c711287308@nixpkgs.nixlore.dev>
In-Reply-To: <97064@nixpkgs.nixlore.dev>
References: <97064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97064#issuecomment-711287308
X-GitHub-Login: lucernae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can also confirm this issue. My current workaround is to use:

```
boot.kernelPackages = pkgs.linuxPackages_5_4
```

then `nixos-rebuild switch`.

For anyone noobs like me, in the original issue after doing upgrade you lose access of the pi after upgrading to `boot.kernelPackages = pkgs.linuxPackages_latest`. You can't use keyboard and the boot are stuck to the default boot with `Starting kernel...` messages hanging via HDMI. SSH doesn't seems to work (maybe the pi hasn't boot at all). To recover access, I did the following:

1. My recovery pi setup consists of USB keyboard + HDMI + Ethernet. But sometimes your USB keyboard is undetected. Try to unplug and put it on other slot. Sometimes it works. When it works, immediately press any button to get into uboot. Proceed with the boot by typing `boot`, but then you get to choose which generation of Nixos you want to boot. Choose your last known configuration then, work from there to recover.

2. If above method fails, extract your SD card and mount it to any linux OS. However, I only have SD card reader over MacOS, but mac can't mount ext4 device. So I use live usb in my macos just to get into a linux OS. From there mount the sdcard manually:

```
mount -t ext4 /dev/disk/by-label/NIXOS_SD /mnt/pi
```

Where `/mnt/pi` is your mount point. From there, edit `/mnt/pi/boot/extlinux/extlinux.conf` and change the default boot to your last know configuration to recover.


I think for useful reason this notes can be included in the NixOS ARM wiki. It could be helpful for noobs like me out there. A better way to test new image would be to just use `nixos-rebuild boot` then manually choose the new generation at boot, so if it doesn't work, the boot will choose your working default setup.
