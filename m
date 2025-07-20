From: "broke" <broke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS on Raspberry Pi 4 Model B | bluetoothctl issue: No default controller available
Date: Sun, 20 Jul 2025 13:52:45 +0000
Message-ID: <123725.c3094541104@nixpkgs.nixlore.dev>
In-Reply-To: <123725@nixpkgs.nixlore.dev>
References: <123725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123725#issuecomment-3094541104
X-GitHub-Login: broke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,
I've could fixed this issue for my installation.

TLDR: Remove/Comment `dtoverlay=miniuart-bt`in `/boot/config.txt`.

Long Story:
I was following [this guide](https://carlosvaz.com/posts/nixos-on-raspberry-pi-4-with-uefi-and-zfs/) to install NixOS on an external SSD with ZFS and UEFI. As installation medium i used this [build](https://hydra.nixos.org/build/302280469) on a SD-Card. In the guide there is an update mentioning that you can just copy the firmware of the installation media. This gave me an UBoot environment. Instead i followed the previous method with:
```bash
# nix-shell -p wget unzip
# cd /mnt/boot/
# wget https://github.com/pftf/RPi4/releases/download/v1.42/RPi4_UEFI_Firmware_v1.42.zip
# unzip RPi4_UEFI_Firmware_v1.42.zip
# rm Readme.md RPi4_UEFI_Firmware_v1.42.zip
```
After `nixos-install` i rebooted and entered UEFI with **ESC**.
There i disabled the 3GB limit for my 8GB RPi4 with `Device Manager → Raspberry Pi Configuration → Advanced Configuration → Limit RAM to 3 GB = Disabled`

Now i booted into NixOS installation where i pulled my flake based config.
```nix
# flake.nix
{
  description = "NixOS hosts configuration file";

  inputs = {
    # Latest stable-small nix-packages for faster updates on servers with less
    # packages.
    nixpkgs-small.url = "github:NixOS/nixpkgs/nixos-25.05-small";

    # Nixos hardware tweaks
    nixos-hardware.url = "github:NixOS/nixos-hardware/master";
  };

  outputs = { self, nixpkgs-small, nixos-hardware, ... } : {

    # Configuration for host
    nixosConfigurations.pi = nixpkgs-small.lib.nixosSystem {
      modules = [
        nixos-hardware.nixosModules.raspberry-pi-4
        ./hosts/pi/configuration.nix
      ];
    };
  };
}
```
```nix
# configuration.nix
{ config, lib, pkgs, ... }:

{
  imports = [
    # Include the results of the hardware scan.
    ./hardware-configuration.nix
  ];

  # Add ZFS support for boot environment
  boot.supportedFilesystems = [ "zfs" ];
  # Use the extlinux boot loader. (NixOS wants to enable GRUB by default)
  boot.loader.grub.enable = false;
  boot.loader.generic-extlinux-compatible.enable = false;
  # Since we are using UEFI on RPi4 we use UEFI boot loader
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.systemd-boot.enable = true;

  boot.kernelPackages = lib.mkForce pkgs.linuxPackages_latest;

  boot.kernelParams = [
    # quirks to avoid uas on Sabrent EC-SSHD USB3.0 to SATA adapter
    "usb-storage.quirks=152d:a578:u"
    # Avoid black screen when KMS is entered because KMS fails
    "nomodeset"
  ];

  hardware.bluetooth.enable = true;
  hardware.bluetooth.powerOnBoot = true;

  networking.hostName = "pi";

  environment.systemPackages = with pkgs; [
    libraspberrypi
    raspberrypi-eeprom
  ];

  # ...

  system.stateVersion = "25.05";
}
```
As can be seen i use `nixos-hardware` but with the latest mainline kernel (`boot.kernelPackages = lib.mkForce pkgs.linuxPackages_latest;`).
Now reboot and enter UEFI again where you enable Devicetree with `Device Manager → Raspberry Pi Configuration → Advanced Configuration → System Table Selection = ACPI + Devicetree`.

With this configuration i could see hci0 getting properly initialized with a chance of 1/100 after each reboot.
Most of the time i could see:
```
Bluetooth: hci0: command 0x0c03 tx timeout                                                                                                      
Bluetooth: hci0: BCM: Reset failed (-110)
```
some times:
```
Bluetooth: hci0: Received unexpected HCI Event 0x00
Bluetooth: hci0: Frame reassembly failed (-84)
Bluetooth: hci0: Frame reassembly failed (-84)
Bluetooth: hci0: Frame reassembly failed (-84)
Bluetooth: hci0: Frame reassembly failed (-84)
Bluetooth: hci0: unexpected event 0x10 length: 0 < 1
```
I found following note on the [baud rate stability of the miniuart](https://www.raspberrypi.com/documentation/computers/configuration.html#mini-uart-and-cpu-core-frequency).
Furthermore i found in `/boot/config.txt` that miniuart is used for BT by `dtoverlay=miniuart-bt`.
Removing/Commenting this option made Bluetooth work on each boot.

Update: I just noticed that `config.txt` causing this issue was coming from the [UEFI firmware image](https://github.com/pftf/RPi4)
