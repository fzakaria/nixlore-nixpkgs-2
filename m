From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Raspberry Pi 3 B+ PoE module fan not working
Date: Sat, 30 Jan 2021 17:06:46 +0000
Message-ID: <111328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111328
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a Raspberry Pi 3 B+ with the PoE module. I'm setting up the kernel and device tree with:
```
  boot.kernelPackages = pkgs.linuxPackages_rpi3;
  hardware.deviceTree.enable = true;
  hardware.deviceTree.base = pkgs.device-tree_rpi;
  hardware.deviceTree.overlays = [ "${pkgs.device-tree_rpi.overlays}/rpi-poe.dtbo" ];
```

The fan on the PoE module fails to spin and there are the following messages in dmesg:
```
[    8.638458] raspberrypi-firmware soc:firmware: Request 0x00030049 returned status 0x80000001
[    8.642211] rpi-poe-fan rpi-poe-fan@0: Failed to get default PWM value: -22
[    8.681752] rpi-poe-fan: probe of rpi-poe-fan@0 failed with error -22
```

(Note: The same configuration.nix entries - but with pkgs.linuxPackages_rpi4 - make the fan work correctly on Raspberry Pi 4)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/111328
