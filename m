From: "pschyska" <pschyska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS on Raspberry Pi 4 Model B | bluetoothctl issue: No default controller available
Date: Thu, 01 Sep 2022 12:01:23 +0000
Message-ID: <123725.c1234181859@nixpkgs.nixlore.dev>
In-Reply-To: <123725@nixpkgs.nixlore.dev>
References: <123725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123725#issuecomment-1234181859
X-GitHub-Login: pschyska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks, @pschyska. I tried pieces of your config, and I narrowed the issue down to, believe it or not, the kernel: `linuxPackages` works fine, but `linuxPackages_rpi` does not.

I assume you mean `linuxPackages_rpi4` and it's not hard to believe that this is the issue 🙁 Raspberry foundation are doing some things that upstream kernel doesn't agree with, IIUC, beginning with the naming of the SoC in DeviceTree (e.g. for pi3-b, rpi foundation calls it bcm2710-rpi-3-b. and upstream kernel bcm2837-rpi-3-b, although it looked like at least for the 4's both name it bcm2711, but I'm no expert...) and probably custom kernel modules, firmware blobs and so on.
Did you take a look at [nixos-hardware/raspberry-pi/4](https://github.com/NixOS/nixos-hardware/blob/master/raspberry-pi/4/default.nix) and its includes? This config is supposed to work with linuxPackages_rpi4. In particular, you need [hardware.enableRedistributableFirmware](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/hardware/all-firmware.nix#L65) so that you get `pkgs.raspberrypiWirelessFirmware`.
