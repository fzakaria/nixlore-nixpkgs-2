From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3B is missing wlan0 interface
Date: Wed, 09 Feb 2022 08:36:40 +0000
Message-ID: <115652.c1033489751@nixpkgs.nixlore.dev>
In-Reply-To: <115652@nixpkgs.nixlore.dev>
References: <115652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115652#issuecomment-1033489751
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I found the problem. 

Enabling `hardware.enableRedistributableFirmware` as suggested in the Wiki, or done automatically when using `nixos-generate-config` adds both - `firmwareLinuxNonfree` and `raspberrypiWirelessFirmware` firmwares.

Now, the latter includes a `brcmfmac43430-sdio.txt` file is read by the kernel to initialize the firmware driver (AFAIU) but the CLM blob files the are symlinked in the `/run/current-system/firmware/brcm` directory are from the former firmware package:
```console
$ ls -lh /run/current-system/firmware/brcm/brcmfmac43430*
lrwxrwxrwx 1 root root 118 Jan  1  1970 /run/current-system/firmware/brcm/brcmfmac43430a0-sdio.bin -> /nix/store/dv61y4zzk10zf1vz22a1avz4b5gay8b2-firmware-linux-nonfree-20211216/lib/firmware/brcm/brcmfmac43430a0-sdio.bin
lrwxrwxrwx 1 root root 129 Jan  1  1970 /run/current-system/firmware/brcm/brcmfmac43430a0-sdio.ilife-S806.txt -> /nix/store/dv61y4zzk10zf1vz22a1avz4b5gay8b2-firmware-linux-nonfree-20211216/lib/firmware/brcm/brcmfmac43430a0-sdio.ilife-S806.txt
lrwxrwxrwx 1 root root 137 Jan  1  1970 /run/current-system/firmware/brcm/brcmfmac43430a0-sdio.jumper-ezpad-mini3.txt -> /nix/store/dv61y4zzk10zf1vz22a1avz4b5gay8b2-firmware-linux-nonfree-20211216/lib/firmware/brcm/brcmfmac43430a0-sdio.jumper-ezpad-mini3.txt
lrwxrwxrwx 1 root root 132 Jan  1  1970 /run/current-system/firmware/brcm/brcmfmac43430a0-sdio.ONDA-V80 PLUS.txt -> /nix/store/dv61y4zzk10zf1vz22a1avz4b5gay8b2-firmware-linux-nonfree-20211216/lib/firmware/brcm/brcmfmac43430a0-sdio.ONDA-V80 PLUS.txt
lrwxrwxrwx 1 root root 132 Jan  1  1970 /run/current-system/firmware/brcm/brcmfmac43430-sdio.AP6212.txt -> /nix/store/bh5nwxay6f7h7j7klhggfnrfby33z38q-raspberrypi-wireless-firmware-2021-06-28/lib/firmware/brcm/brcmfmac43430-sdio.AP6212.txt
lrwxrwxrwx 1 root root 125 Jan  1  1970 /run/current-system/firmware/brcm/brcmfmac43430-sdio.bin -> /nix/store/bh5nwxay6f7h7j7klhggfnrfby33z38q-raspberrypi-wireless-firmware-2021-06-28/lib/firmware/brcm/brcmfmac43430-sdio.bin
lrwxrwxrwx 1 root root 121 Jan  1  1970 /run/current-system/firmware/brcm/brcmfmac43430-sdio.clm_blob -> /nix/store/dv61y4zzk10zf1vz22a1avz4b5gay8b2-firmware-linux-nonfree-20211216/lib/firmware/brcm/brcmfmac43430-sdio.clm_blob
lrwxrwxrwx 1 root root 143 Jan  1  1970 /run/current-system/firmware/brcm/brcmfmac43430-sdio.Hampoo-D2D3_Vi8A1.txt -> /nix/store/bh5nwxay6f7h7j7klhggfnrfby33z38q-raspberrypi-wireless-firmware-2021-06-28/lib/firmware/brcm/brcmfmac43430-sdio.Hampoo-D2D3_Vi8A1.txt
lrwxrwxrwx 1 root root 132 Jan  1  1970 /run/current-system/firmware/brcm/brcmfmac43430-sdio.MUR1DX.txt -> /nix/store/bh5nwxay6f7h7j7klhggfnrfby33z38q-raspberrypi-wireless-firmware-2021-06-28/lib/firmware/brcm/brcmfmac43430-sdio.MUR1DX.txt
lrwxrwxrwx 1 root root 138 Jan  1  1970 /run/current-system/firmware/brcm/brcmfmac43430-sdio.raspberrypi,3-model-b.txt -> /nix/store/dv61y4zzk10zf1vz22a1avz4b5gay8b2-firmware-linux-nonfree-20211216/lib/firmware/brcm/brcmfmac43430-sdio.raspberrypi,3-model-b.txt
lrwxrwxrwx 1 root root 141 Jan  1  1970 /run/current-system/firmware/brcm/brcmfmac43430-sdio.raspberrypi,model-zero-w.txt -> /nix/store/dv61y4zzk10zf1vz22a1avz4b5gay8b2-firmware-linux-nonfree-20211216/lib/firmware/brcm/brcmfmac43430-sdio.raspberrypi,model-zero-w.txt
lrwxrwxrwx 1 root root 141 Jan  1  1970 /run/current-system/firmware/brcm/brcmfmac43430-sdio.raspberrypi-rpi.txt -> /nix/store/bh5nwxay6f7h7j7klhggfnrfby33z38q-raspberrypi-wireless-firmware-2021-06-28/lib/firmware/brcm/brcmfmac43430-sdio.raspberrypi-rpi.txt
lrwxrwxrwx 1 root root 137 Jan  1  1970 /run/current-system/firmware/brcm/brcmfmac43430-sdio.sinovoip,bpi-m2-plus.txt -> /nix/store/dv61y4zzk10zf1vz22a1avz4b5gay8b2-firmware-linux-nonfree-20211216/lib/firmware/brcm/brcmfmac43430-sdio.sinovoip,bpi-m2-plus.txt
lrwxrwxrwx 1 root root 138 Jan  1  1970 /run/current-system/firmware/brcm/brcmfmac43430-sdio.sinovoip,bpi-m2-ultra.txt -> /nix/store/dv61y4zzk10zf1vz22a1avz4b5gay8b2-firmware-linux-nonfree-20211216/lib/firmware/brcm/brcmfmac43430-sdio.sinovoip,bpi-m2-ultra.txt
lrwxrwxrwx 1 root root 137 Jan  1  1970 /run/current-system/firmware/brcm/brcmfmac43430-sdio.sinovoip,bpi-m2-zero.txt -> /nix/store/dv61y4zzk10zf1vz22a1avz4b5gay8b2-firmware-linux-nonfree-20211216/lib/firmware/brcm/brcmfmac43430-sdio.sinovoip,bpi-m2-zero.txt
lrwxrwxrwx 1 root root 132 Jan  1  1970 /run/current-system/firmware/brcm/brcmfmac43430-sdio.sinovoip,bpi-m3.txt -> /nix/store/dv61y4zzk10zf1vz22a1avz4b5gay8b2-firmware-linux-nonfree-20211216/lib/firmware/brcm/brcmfmac43430-sdio.sinovoip,bpi-m3.txt
lrwxrwxrwx 1 root root 125 Jan  1  1970 /run/current-system/firmware/brcm/brcmfmac43430-sdio.txt -> /nix/store/bh5nwxay6f7h7j7klhggfnrfby33z38q-raspberrypi-wireless-firmware-2021-06-28/lib/firmware/brcm/brcmfmac43430-sdio.txt
```

Disabling `hardware.enableRedistributableFirmware` and explicitly only using the `firmwareLinuxNonfree` firmware makes this work for me:
```
  hardware.enableRedistributableFirmware = false;
  hardware.firmware = [ pkgs.firmwareLinuxNonfree ];
```
```
[Tue Feb  8 23:34:03 2022] brcmfmac: brcmf_fw_alloc_request: using brcm/brcmfmac43430-sdio for chip BCM43430/1
[Tue Feb  8 23:34:03 2022] usbcore: registered new interface driver brcmfmac
[Tue Feb  8 23:34:03 2022] Bluetooth: hci0: BCM: 'brcm/BCM43430A1.hcd'
[Tue Feb  8 23:34:03 2022] Bluetooth: hci0: BCM: 'brcm/BCM.hcd'
[Tue Feb  8 23:34:03 2022] brcmfmac: brcmf_fw_alloc_request: using brcm/brcmfmac43430-sdio for chip BCM43430/1
[Tue Feb  8 23:34:03 2022] brcmfmac: brcmf_c_preinit_dcmds: Firmware: BCM43430/1 wl0: Mar 30 2021 01:12:21 version 7.45.98.118 (7d96287 CY) FWID 01-32059766
```
I did not yet check whether using the `raspberrypiWirelessFirmware` alone would also work; is there a reason to prefer one over the other, or is there even a reason to use raspberrypiWirelessFirmware at all given that the linux-firmware includes up-to-date firmware files?
