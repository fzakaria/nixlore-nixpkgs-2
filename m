From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 5 support
Date: Sun, 21 Apr 2024 16:07:05 +0000
Message-ID: <260754.c2068115767@nixpkgs.nixlore.dev>
In-Reply-To: <260754@nixpkgs.nixlore.dev>
References: <260754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-2068115767
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @RyanGibb Nice. I would like to summarize the current state already in the Wiki. Maybe you can help me answer a few questions: The original Raspberry Debian based SD card image has a custom boot loader on a separate partition mounted as `/boot/firmware` that loads the kernel (and rest of the system) but doesn't support UEFI. The current setup uses an "EDK2" boot loader that supports UEFI instead in that `/boot` partition. Here we could also place U-boot. Why do we need UEFI at all and can't we reuse the standard pi boot loader? What advantages has U-boot? Where does the bootloader systemd-boot suggested by @leo60228 in [#260754 (comment)](https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-1912908878) fit in? Is that another boot-stage after this UEFI bootloader and does this systemd-boot live in the `/nix` partition then?

So I'm stepping outside my comfort zone a little bit here but I believe U-boot is a first and second stage bootloader targetting embedded devices. Whereas UEFI is a first-stage bootloader and grub/systemd-boot are second-stage bootloaders (which are installed to the `/efi/` partition). I think the debian image uses bootcode.bin from https://github.com/raspberrypi/firmware but this doesn't seem to be open source.

> Are all these boot loaders able to boot headless? I for example have no external monitor and couldn't click or type anything outside an ssh connection. With the custom pi boot loader all boot settings are easily editable via `sudo rpi-eeprom-config --edit` or `sudo nano /boot/firmware/config.txt`.

I don't have any issues booting U-boot headless. I think it can be configured somehow but I haven't looked into it.
