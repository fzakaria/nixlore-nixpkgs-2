From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/uboot-builder: enable uboot support for rpi4
Date: Sun, 01 Oct 2023 01:42:08 +0000
Message-ID: <257981.c1741918759@nixpkgs.nixlore.dev>
In-Reply-To: <257981@nixpkgs.nixlore.dev>
References: <257981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257981#issuecomment-1741918759
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All options to manage the platform firmware for the Raspberry Pi [have been formally deprecated](https://github.com/NixOS/nixpkgs/pull/241534) a few months back.

These options, including the U-Boot management options, may not work as expected for the default expected settings. 

These files:

 - https://github.com/NixOS/nixpkgs/blob/78c07ab688cde97d6705d9507ccbc99a2001d970/nixos/modules/system/boot/loader/raspberrypi/uboot-builder.sh#L22-L38

Will be installed to the same location as these files:

 - https://github.com/NixOS/nixpkgs/blob/78c07ab688cde97d6705d9507ccbc99a2001d970/nixos/modules/system/boot/loader/raspberrypi/uboot-builder.sh#L19-L20

***This most likely does not do what people expect***. For this to work "correctly", you have to have a setup where the platform firmware partition is mounted at `/boot` on the Raspberry Pi, which is not a recommended, and is not a supported configuration.
