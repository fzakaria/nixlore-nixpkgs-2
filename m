From: "lloeki" <lloeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS on Raspberry Pi 4 Model B | bluetoothctl issue: No default controller available
Date: Thu, 29 Jun 2023 19:44:47 +0000
Message-ID: <123725.c1613705556@nixpkgs.nixlore.dev>
In-Reply-To: <123725@nixpkgs.nixlore.dev>
References: <123725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123725#issuecomment-1613705556
X-GitHub-Login: lloeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those looking to fix this when using `nixos-hardware` (`linuxPackages_rpi4` kernel, no change to `useGenerationDeviceTree`), here's a quick hack to apply the above bits to the device tree Linux-side:
```
# bluetooth.nix

{ config, lib, pkgs, ... }:

let
  cfg = config.hardware.raspberry-pi."4".bluetooth;
in
{
  options.hardware = {
    raspberry-pi."4".bluetooth = {
      enable = lib.mkEnableOption ''
        configuration for bluetooth
      '';
    };
  };

  config = lib.mkIf cfg.enable {
    hardware.raspberry-pi."4".apply-overlays-dtmerge.enable = lib.mkDefault true;
    # doesn't work for the CM module, so we exclude e.g. bcm2711-rpi-cm4.dts
    hardware.deviceTree.filter = "bcm2711-rpi-4*.dtb";

    hardware.deviceTree = {
      overlays = [
        {
          name = "bluetooth-overlay";
          dtsText = ''
            /dts-v1/;
            /plugin/;
            
            / {
                compatible = "brcm,bcm2711";
            
                fragment@0 {
                    target = <&uart0_pins>;
                    __overlay__ {
                            brcm,pins = <30 31 32 33>;
                            brcm,pull = <2 0 0 2>;
                    };
                };
            };
          '';
        }
      ];
    };
  };
}
```
```
# configuration.nix

  imports =
    [
      # ...
      ./bluetooth.nix
      # ...
    ];

  hardware.bluetooth.enable = true;
  hardware.raspberry-pi."4".bluetooth.enable = true;

  systemd.services.btattach = {
    before = [ "bluetooth.service" ];
    after = [ "dev-ttyAMA0.device" ];
    wantedBy = [ "multi-user.target" ];
    serviceConfig = {
      ExecStart = "${pkgs.bluez}/bin/btattach -B /dev/ttyAMA0 -P bcm -S 3000000";
    };
  };
```
With that I was able to:

- have `rfkill` show bluetooth right away (fixed by `btattach`)
- have a clean `dmesg | grep -I blue` i.e no ` Bluetooth: hci0: BCM: Reset failed (-110)` anymore
- have `hcitool dev` list the `hci0` bluetooth device
- pair devices using `bluetoothctl` (no more `No default controller available`)

I'm probably going to contribute that back to the `nixos-hardware` repo.
