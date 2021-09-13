From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4: Can't mount SD card during boot [new model]
Date: Mon, 13 Sep 2021 16:21:44 +0000
Message-ID: <135828.c918359063@nixpkgs.nixlore.dev>
In-Reply-To: <135828@nixpkgs.nixlore.dev>
References: <135828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135828#issuecomment-918359063
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applying the `emmc2bus` change from the running DT makes things work fine. Here it is as an overlay:
```dts
// SPDX-License-Identifier: GPL-2.0
/dts-v1/;
/plugin/;
/ {
    compatible = "brcm,bcm2711";
    fragment@1 {
        target = <&emmc2bus>;
        __overlay__ {
            dma-ranges = <0x00 0x00 0x00 0x00 0xfc000000>;
        };
    };
};
```
There's also an interesting note in the device tree: https://github.com/raspberrypi/linux/blob/rpi-5.10.y/arch/arm/boot/dts/bcm2711.dtsi#L423
