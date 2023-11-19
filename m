From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Formally deprecate `boot.loader.raspberryPi`
Date: Sun, 19 Nov 2023 22:09:44 +0000
Message-ID: <241534.c1817993212@nixpkgs.nixlore.dev>
In-Reply-To: <241534@nixpkgs.nixlore.dev>
References: <241534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241534#issuecomment-1817993212
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dbarrosop: I ended up using https://github.com/NixOS/nixos-hardware (which sets `boot.loader.generic-extlinux-compatible.enable = true;`, and maybe does some other things by default, but probably setting it directly is enough - I did it because it had options related to the device tree overlays).

Then I used this procedure (taken from a comment in my config so I don't forget it myself):

Generating contents for /boot: https://github.com/NixOS/nixpkgs/pull/261857

* Clone the nixpkgs repository (possibly on another machine) and check out https://github.com/NixOS/nixpkgs/pull/261857
* Go into the nixpkgs/nixos directory
* Create a file firmware-rpi4.nix:
 ```nix
  {
    imports = [
     ./modules/installer/sd-card/sd-image-aarch64.nix
    ];
    nixpkgs = {
      crossSystem.system = "aarch64-linux";
      overlays = [ ];
    };
  }
```
* Build the contents of the firmware partition:
  `$ nix-build . -A config.sdImage.firmwarePartitionContents -I nixos-config=./firmware-rpi4.nix`
* Copy the contents of `./result` to the `/boot` partition of the Raspberry Pi (keep existing content in mind - maybe move them to a backup directory)
* (Optional) remove unused/old files from `/boot` (e.g. ones that were not timestamped after the switch to `boot.loader.generic-extlinux-compatible.enable = true;`)
* Remaining content:
  ```
  armstub8-gic.bin
  bcm2711-rpi-400.dtb
  bcm2711-rpi-4-b.dtb
  bcm2711-rpi-cm4.dtb
  bcm2711-rpi-cm4s.dtb
  bootcode.bin
  config.txt
  extlinux/extlinux.conf
  fixup4cd.dat
  fixup4.dat
  fixup4db.dat
  fixup4x.dat
  fixup_cd.dat
  fixup.dat
  fixup_db.dat
  fixup_x.dat
  nixos/<overlays, Image, initrd files>
  start4cd.elf
  start4db.elf
  start4.elf
  start4x.elf
  start_cd.elf
  start_db.elf
  start.elf
  start_x.elf
  u-boot-rpi3.bin
  u-boot-rpi4.bin
  ```
Hope this helps!
