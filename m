From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm.service: Two services allocated for the same bus name org.gnome.DisplayManager, refusing operation
Date: Mon, 11 Jan 2021 15:36:28 +0000
Message-ID: <108672.c758028677@nixpkgs.nixlore.dev>
In-Reply-To: <108672@nixpkgs.nixlore.dev>
References: <108672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108672#issuecomment-758028677
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@piegamesde I have the same error. I booted into an older generation gdm worked fine (could be a lucky reboot or the older generation is fine :shrug:) but when I'm in i3 running `systemctl status gdm.service` I still see that error.

Slightly trimmed config:
```nix
{ config, pkgs, ... }:

let
  linuxPackages = pkgs.linuxPackages_latest;
  hasklig = pkgs.callPackage ./hasklig.nix { };
  hm = import <home-manager> {};
in {
  imports = [
    ./hardware-configuration.nix
    ./nixos-hardware/lenovo/thinkpad/x1-extreme/gen1
  ];

  nix = {
    package = pkgs.nixFlakes;
    extraOptions = ''
      experimental-features = nix-command flakes
    '';
  };

  boot.tmpOnTmpfs = true;
  # Use the systemd-boot EFI boot loader.
  boot = {
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
    };
    kernelPackages = linuxPackages;
    kernelModules = [ "kvm-intel" ];
    # extraModulePackages = [ config.boot.kernelPackages.exfat-nofuse ]; exfat should be in kernel >= 5.4
    extraModulePackages = [ linuxPackages.v4l2loopback ];
  };

  system.activationScripts.symlinkBinBash = ''
    ln -sf /run/current-system/sw/bin/bash /bin/bash
  '';

  time.timeZone = "Europe/London";

  programs = {
    nm-applet.enable = true;
    bash.enableCompletion = true;
  };

  # Required for zsh completion
  environment.pathsToLink = [ "/share/zsh" ];


  # Sound
  boot.extraModprobeConfig = ''
    options snd slots=snd-hda-intel
  '';

  nixpkgs.config.allowUnfree = true;

  services = {
    fstrim.enable = true;
    gvfs.enable = true;
    xserver = {
      enable = true;
      layout = "gb";
      libinput.enable = true;
      # displayManager.startx.enable = true;
      autorun = true; # swap hm
      displayManager.defaultSession = "none+i3"; # swap hm
      # desktopManager.default = "none";
      displayManager.gdm.enable = true;
      # dpi = 282;
      windowManager = {
        i3 = {
          enable = true;
          package = pkgs.i3-gaps;
        };
        # default = "i3";
      };
    };
  };

  # Hardware encoding
  nixpkgs.config.packageOverrides = pkgs: {
    vaapiIntel = pkgs.vaapiIntel.override { enableHybridCodec = true; };
    nur = import (builtins.fetchTarball "https://github.com/nix-community/NUR/archive/master.tar.gz") {
      inherit pkgs;
    };
  };

  hardware = {
    bluetooth.enable = true;
    cpu.intel.updateMicrocode = true;
    # bumblebee.enable = true;
    opengl = {
      enable = true;
      driSupport32Bit = true; # steam fix
      extraPackages = with pkgs; [
        vaapiIntel
        vaapiVdpau
        libvdpau-va-gl
        intel-media-driver # only available starting nixos-19.03 or the current nixos-unstable
      ];
    };
  };

  # Optimus
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware = {
    nvidia = {
      modesetting.enable = true;
      prime = {
        sync.enable = true;
        nvidiaBusId = "PCI:1:0:0";
        intelBusId = "PCI:0:2:0";
      };
    };
  };

  # Auto suspend settings
  powerManagement.enable = true;
  services.logind = {
    lidSwitch = "suspend";
    lidSwitchDocked = "ignore";
    lidSwitchExternalPower = "ignore";
  };
  services.tlp.enable = true;

  users = {
    users.yo = {
      isNormalUser = true;
      extraGroups = [ "wheel" "docker" "networkmanager" "video" "audio" ];
    };
  };

  system.stateVersion = "20.09";
}
```
