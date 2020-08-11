From: "AntonLydike" <AntonLydike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 20.3 initrd.network.ssh Dropbear does not find SSH host key
Date: Tue, 11 Aug 2020 20:06:10 +0000
Message-ID: <95166.c672251363@nixpkgs.nixlore.dev>
In-Reply-To: <95166@nixpkgs.nixlore.dev>
References: <95166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95166#issuecomment-672251363
X-GitHub-Login: AntonLydike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah sorry, I use EFI+grub. This is the whole boot + networking section in my config:
```nix
{ config, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  # Use the systemd-boot EFI boot loader.
  fileSystems.boot.device = "/dev/disk/by-uuid/<uuid>";
  fileSystems.boot.mountPoint = "/boot";

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.efi.efiSysMountPoint = "/boot/EFI";
  boot.loader.grub = {
    enable = true;
    device = "nodev";
    version =   2;
    efiSupport = true;
    enableCryptodisk = true;
    useOSProber = true;
  };
  boot.initrd.luks.devices.root = {
    device = "/dev/disk/by-uuid/<uuid>";
    preLVM = true;
    allowDiscards = true;
  };
  # enable ssh in initrd
  boot.initrd.availableKernelModules = [ "igb" ];
  boot.initrd.network = {
    enable = true;
    ssh = {
      enable = true;
      port = 2222;
      authorizedKeys = [ "ecdsa-sha2-nistp256 <key>" ];
      hostECDSAKey = /etc/nixos/host_ecdsa_key;
    };
    postCommands = ''
      echo 'cryptsetup-askpass' >> /root/.profile
    '';
  };

  boot.tmpOnTmpfs = true;

  networking.hostName = "hostname"; # Define your hostname.
  networking.networkmanager = {
    enable = true;
  };
  networking.nameservers = [
      "192.168.0.1"
      "194.150.168.168"
      "212.82.226.212"
      "1.1.1.1"
  ];

  networking.wireless.enable = false;  # Enables wireless support via wpa_supplicant.

  networking.interfaces.enp10s0.useDHCP = true;
  # other settings
```
