From: "paralin" <paralin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aarch64: gtk+3 dependency cairo-xlib not found
Date: Sat, 31 Oct 2020 00:49:05 +0000
Message-ID: <102137.c719859327@nixpkgs.nixlore.dev>
In-Reply-To: <102137@nixpkgs.nixlore.dev>
References: <102137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102137#issuecomment-719859327
X-GitHub-Login: paralin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Config
```
{ config, pkgs, lib, ... }:

{
  imports = [
    ./hardware-configuration.nix
    <nixpkgs/nixos/modules/virtualisation/docker-image.nix>
  ];

  documentation.doc.enable = false;
  networking.firewall.enable = false;
  networking.interfaces.eth0.useDHCP = false;
  networking.nameservers = [ "1.1.1.1" "8.8.8.8" ];
  networking.networkmanager.enable = false;
  networking.resolvconf.dnsExtensionMechanism = false;
  networking.useDHCP = false;
  networking.wireless.enable = false;
  security.audit.enable = false;
  security.sudo.enable = true;
  systemd.enableEmergencyMode = false;
  systemd.services.rescue.enable = false;

  boot.isContainer = true;
  boot.loader = {
    systemd-boot.enable = false;
    efi.canTouchEfiVariables = false;
  };

  # List packages installed in system profile. To search by name, run:
  # $ nix-env -qaP | grep wget
  environment.systemPackages = with pkgs; [
    bashInteractive
    cacert
    nix
    tree
    wget
    git
    curl
    tmux
    gnumake
    unzip
    vim
    pavucontrol
  ];           

  nixpkgs.config = {
    allowUnfree = true; # Allow "unfree" packages.
  };

  # don't set sycstl values in a container
  systemd.services.systemd-sysctl.restartTriggers = lib.mkForce [ ];
  environment.etc."sysctl.d/60-nixos.conf" = lib.mkForce { text = "# disabled\n"; };
  environment.etc."sysctl.d/50-default.conf" = lib.mkForce { text = "# diasbled\n"; };
  environment.etc."sysctl.d/50-coredump.conf" = lib.mkForce { text = "# disabled\n"; };
  boot.kernel.sysctl = lib.mkForce { };

  # add sudo group
  users.groups.sudo = {};
  security.sudo.extraRules = [
    { groups = [ "sudo" ]; commands = [ { command = "ALL"; options = [ "NOPASSWD" ]; } ]; }
  ];

  # add skiff core default user
  users.extraUsers.core = {
    isNormalUser = true;
    home = "/home/core";
    description = "Skiff Core";
    extraGroups = ["wheel" "vboxusers" "sudo"];
    createHome = true;
    shell = "/run/current-system/sw/bin/bash";
  };

  hardware.opengl = {
    enable = true;
    setLdLibraryPath = true;
    package = pkgs.mesa_drivers;
  };

  services.xserver.enable = true;
  services.xserver.layout = "us";

  # modesetting: for fkms or kms vc4 drivers
  services.xserver.videoDrivers = [ "modesetting" ];

  # Enable Lightdm
  services.xserver.displayManager.lightdm = {
    enable = true;
  };
  services.xserver.desktopManager.xfce.enable = true;
}

```
