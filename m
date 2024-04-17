From: "i-can-not-program" <i-can-not-program@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 5 support
Date: Wed, 17 Apr 2024 12:05:53 +0000
Message-ID: <260754.c2061105592@nixpkgs.nixlore.dev>
In-Reply-To: <260754@nixpkgs.nixlore.dev>
References: <260754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-2061105592
X-GitHub-Login: i-can-not-program
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have installed NixOS on my rpi5 but the gpu doesn't work, it just uses llvmpipe. i have set `dtoverlay=vc4-kms-v3d-pi5` in `/boot/config.txt` and changed to device tree mode
It would be appreciated if someone could provide a example config with the gpu working

flake.nix```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nix-rpi5.url = "gitlab:vriska/nix-rpi5";
    nix-rpi5.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = inputs: {
    nixosConfigurations.rpi = inputs.nixpkgs.lib.nixosSystem {
      modules = [ ./rpi.nix ./configuration.nix { _module.args = {inherit inputs;}; } ];
    };
  };
}
```
configuration.nix
```nix
{ config, pkgs, lib, ... }:

{
  imports = [];

  networking = {
    networkmanager.enable = false;
    wireless.iwd = {
      enable = true;
      settings = {
        General.EnableNetworkConfiguration = true;
      };
    };
    resolvconf.enable = false;
    dhcpcd.enable = false;
  };
  environment.etc."resolv.conf".text = "nameserver 1.1.1.1";

  services = {
    desktopManager.plasma6.enable      = true;
    displayManager.sddm.enable         = true;
    displayManager.sddm.wayland.enable = true;
  };
  sound.enable = true;
  hardware.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };
  
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  
  system.stateVersion = "24.05";
}
```
rpi.nix
```nix
{ config, lib, pkgs, modulesPath, inputs, ... }:

{
  imports = [(modulesPath + "/installer/scan/not-detected.nix")];

  boot.loader.systemd-boot.enable = true;

  networking.hostName = "rpi";

  boot.initrd.availableKernelModules = [ "usbhid" ];
  boot.initrd.KernelModules = [];
  boot.kernelModules = [];
  boot.extraModulePackages = [];
  boot.kernelPackages = inputs.nix-rpi5.legacyPackages.aarch64-linux.linuxPackages_rpi5;
  boot.kernelParams = [ "quiet" ];

  fileSystems."/" = {
    device = "/dev/disk/by-label/nixos";
    fsType = "ext4";
  };
  fileSystems."/boot" = {
    device = "/dev/disk/by-label/EFI";
    fsType = "vfat";
    options = [ "umask=077" ];
  };

  nixpkgs.hostPlatform = lib.mkDefault "aarch64-linux";
}
```
