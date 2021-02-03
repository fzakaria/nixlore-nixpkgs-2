From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] U-Boot: Adds Orange Pi 3 build
Date: Wed, 03 Feb 2021 17:37:39 +0000
Message-ID: <111700.c772690196@nixpkgs.nixlore.dev>
In-Reply-To: <111700@nixpkgs.nixlore.dev>
References: <111700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111700#issuecomment-772690196
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following is a U-Boot log for my personal build created with the following nix-build command from a local hacked up nixpkgs.
`nix-build -I ./ -v -A pkgsCross.aarch64-multiplatform.ubootOrangePi3`

`Net:   No ethernet found.` may be why eth0 doesn't work.

```
U-Boot SPL 2021.04-rc1 (Jan 01 1980 - 00:00:00 +0000)
DRAM: 1024 MiB
Trying to boot from MMC1
NOTICE:  BL31: v2.4(release):
NOTICE:  BL31: Built : 00:00:00, Jan  1 1980
NOTICE:  BL31: Detected Allwinner H6 SoC (1728)
NOTICE:  BL31: Found U-Boot DTB at 0xc0856c8, model: OrangePi 3
NOTICE:  PSCI: System suspend is unavailable


U-Boot 2021.04-rc1 (Jan 01 1980 - 00:00:00 +0000) Allwinner Technology

CPU:   Allwinner H6 (SUN50I)
Model: OrangePi 3
DRAM:  1 GiB
MMC:   mmc@4020000: 0, mmc@4021000: 2, mmc@4022000: 1
Loading Environment from FAT... Unable to use mmc 1:1... In:    serial@5000000
Out:   serial@5000000
Err:   serial@5000000
Net:   No ethernet found.
starting USB...
Bus usb@5101000: USB EHCI 1.00
Bus usb@5101400: USB OHCI 1.0
Bus usb@5311000: USB EHCI 1.00
Bus usb@5311400: USB OHCI 1.0
scanning bus usb@5101000 for devices... 1 USB Device(s) found
scanning bus usb@5101400 for devices... 1 USB Device(s) found
scanning bus usb@5311000 for devices... 2 USB Device(s) found
scanning bus usb@5311400 for devices... 1 USB Device(s) found
       scanning usb for storage devices... 0 Storage Device(s) found
Hit any key to stop autoboot:  0 
switch to partitions #0, OK
mmc0 is current device
Scanning mmc 0:2...
Found /boot/extlinux/extlinux.conf
Retrieving file: /boot/extlinux/extlinux.conf
2962 bytes read in 5 ms (578.1 KiB/s)
```

# Notes

I've experimented with different kernel versions above 5.4 ( What is included on the 20.09 installer ).

You may want to include the following in your `configuration.nix` and use nixos-unstable in your channels, as more things may start working:

`nix-channel --add https://nixos.org/channels/nixos-unstable`

```nix
  # Use latest kernel: https://github.com/NixOS/nixpkgs/issues/30335#issuecommennt-336031992
  boot.kernelPackages = pkgs.linuxPackages_latest;
```

|   kernel   | wlan0       | eth0        | usb3.0      | hdmi |
|------|-------------|-------------|-------------|--------|
| 5.10 | working     | not working | working     |   working |
| 5.9  | not working | not working | working     | not tested | 
| 5.4  | not working | not working | not working | not tested |
|      |             |             |             |
