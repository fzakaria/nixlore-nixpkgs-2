From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3B is missing wlan0 interface
Date: Wed, 27 Apr 2022 15:02:25 +0000
Message-ID: <115652.c1111112548@nixpkgs.nixlore.dev>
In-Reply-To: <115652@nixpkgs.nixlore.dev>
References: <115652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115652#issuecomment-1111112548
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Also relevant for Raspberry Pi Zero W Got wlan0 to show up with
> > ```
> >   hardware.enableRedistributableFirmware = pkgs.lib.mkForce false;
> >   hardware.firmware = with pkgs; [
> >     raspberrypiWirelessFirmware
> >   ];
> > ```
> 
> This used to work for me on a RPi 3B with linux-rpi 5.10. Since the merge of linux-rpi 5.15 it doesn't anymore.. Anyone got a fix for this?
> 
> ```
> [   21.149317] brcmfmac mmc1:0001:1: Direct firmware load for brcm/brcmfmac43430-sdio.raspberrypi,3-model-b.bin failed with error -2
> [   21.149554] brcmfmac mmc1:0001:1: Direct firmware load for brcm/brcmfmac43430-sdio.bin failed with error -2
> ```

This just works:

```
hardware.enableRedistributableFirmware = true;
```
