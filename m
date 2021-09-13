From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4: Can't mount SD card during boot [new model]
Date: Mon, 13 Sep 2021 20:24:03 +0000
Message-ID: <135828.c918547533@nixpkgs.nixlore.dev>
In-Reply-To: <135828@nixpkgs.nixlore.dev>
References: <135828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135828#issuecomment-918547533
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Answering for the DT issues)

~~@K900 your link isn't where your overlay values are being set:~~

 - https://github.com/raspberrypi/linux/blob/4a929be607a35b33f4d56a77e4ac70613b674e2c/arch/arm/boot/dts/bcm2711.dtsi#L435
```
		dma-ranges = <0x0 0xc0000000  0x0 0x00000000  0x40000000>;
```
Your overlay value sets it at:
```
            dma-ranges = <0x00 0x00 0x00 0x00 0xfc000000>;
```
~~How did you get the values you're using?~~

> **EDIT** *just saw the forum link shared 3 days ago...*

I see [the pre-built dtb](https://github.com/raspberrypi/firmware/blob/e3234b68ec227d0fa8e3f31c56f1370b1c2af880/boot/bcm2711-rpi-4-b.dtb) uses the same as the vendor kernel and mainline does:
```
dma-ranges = <0x00 0xc0000000 0x00 0x00 0x40000000>;
```
(verified throuch `dtc --sort ...`.)

So, *something* knows to affect the `dma-ranges` property of the `emmc2bus`, and we'd need to figure our what is, and why it is, so we can then ask around at mainline (where?) about a proper solution I guess.

In *theory*, if your values comes from the running U-Boot, U-Boot should have loaded the `.dtb` found on the SD card image, which in turn should be coming from the `raspberrypi/firmware` repo. Though maybe it's not loading the `.dtb` file as I expected?

Now, if it's coming from a non-U-Boot boot (or if U-Boot doesn't load the .dtb file as I assumed) then it means the *vendor firmware* itself is setting it to that value. Which might mean something is wrong in those `dts` files. But it would surprise me that the foundation's device tree is wrong. Especially since @alyssais tested against `linux_rpi4` AFAIUI.
