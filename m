From: "proofconstruction" <proofconstruction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 USB boot support
Date: Sat, 08 May 2021 13:31:58 +0000
Message-ID: <122130.c835365715@nixpkgs.nixlore.dev>
In-Reply-To: <122130@nixpkgs.nixlore.dev>
References: <122130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122130#issuecomment-835365715
X-GitHub-Login: proofconstruction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Came across this issue after having the same problem shown here https://github.com/NixOS/nixpkgs/pull/121720#issuecomment-834738468 , and described here https://github.com/NixOS/nixpkgs/pull/121834#issuecomment-834757063.

To recap for other readers, the problem there is that the latest successful build (nixos-sd-image-21.05pre287596.ae1c8ede09b-aarch64-linux.img) of the “new kernel” variant SD card image here https://hydra.nixos.org/build/142588923 boots from SD card (SanDisk Ultra 32GB A1) correctly to the console, but then USB peripherals cannot be used. By comparison, the most recent successful “raspberrypi4” image here https://hydra.nixos.org/build/134720986 correctly boots and has working USB.

Here’s what I found.

Device info:
Raspberry Pi 4B 8GB, board revision 1.4
EEPROM bootloader version: Thu 29 Apr 16:11:25 UTC 2021 (1619712685)
EEPROM VL805 firmware version: 000138a1

First, baseline tests with the latest Raspberry Pi OS image to establish that the device correctly boots from USB:

______
Test 1, Raspberry Pi OS
USB storage type: flash drive, HP PMAP v125w 16GB
Raspberry Pi OS (2021-03-04-raspios-buster-armhf-lite.img) boots correctly with full functionality.

______
Test 2, Raspberry Pi OS
USB storage type: Samsung 860 Evo m.2 SATA 256GB connected via ASMedia ASM1153E (ArgonOne case)
Raspberry Pi OS (2021-03-04-raspios-buster-armhf-lite.img) boots correctly with full functionality.

______
Tests 3 and 4, NixOS “new kernel” with the build from https://hydra.nixos.org/build/142588923 and the same USB devices:
In both cases, progress gets stuck at the “starting kernel…” screen.

This is the same image that, from an SD card, booted correctly to console but did not have USB.

______
Out of curiosity, I also tested the last successful “raspberrypi4” image on both USB devices, and in both cases get a different failure, which reboots and cycles indefinitely, seen here.

![D905F7BE-F6CF-488B-A4EA-BECA86C4A5AD](https://user-images.githubusercontent.com/74747193/117541044-9b9db200-b044-11eb-8d60-6498c293c1e8.png)
