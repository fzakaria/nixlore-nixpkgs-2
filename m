From: "paralin" <paralin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gstreamer-plugins-base: depends on xext
Date: Thu, 29 Oct 2020 11:01:37 +0000
Message-ID: <102023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102023
X-GitHub-Login: paralin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Build fails for gst-plugins-base - dependency "xext"  not found:
```
Run-time dependency vorbisidec found: YES 1.2.1
Header <vorbis/codec.h> has symbol "vorbis_synthesis_restart" : YES 
Run-time dependency xext found: NO (tried pkgconfig)

sys/meson.build:4:2: ERROR: Dependency "xext" not found, tried pkgconfig

A full log can be found at /build/gst-plugins-base-1.16.2/build/meson-logs/meson-log.txt
-- Looking for pthread_create in pthread - found
-- Found Threads: TRUE  
-- Looking for inet_ntop
  CC       test-proxy-helpers.o
builder for '/nix/store/g5chrhxislqq6lwvn3fhg46raqcmmra1-gst-plugins-base-1.16.2.drv' failed with exit code 1
```
**To Reproduce**
Steps to reproduce the behavior:
1. Install on rpi 4
2. Switch to configuration:
```
{ config, pkgs, lib, ... }:

{
  imports = [
    ./hardware-configuration.nix
    <nixpkgs/nixos/modules/virtualisation/docker-image.nix>
    <nixpkgs/nixos/modules/installer/cd-dvd/channel.nix>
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
    xorg.libXext
    tree
    wget
    git
    gnupg
    chromium
    emacs
    curl
    tmux
    gnumake
    unzip
    imagemagick
    vlc
    ag
    xclip
    lightlocker
    gparted
    uget
    blueman
    pavucontrol
    ghostscript
    zuki-themes
    faba-icon-theme
    faba-mono-icons
    xfce.xfce4notifyd

    go
    openjdk
    nodejs
  ];           

  nixpkgs.config = {
    allowUnfree = true; # Allow "unfree" packages.
  };

  environment.variables = { GOROOT = [ "${pkgs.go.out}/share/go" ]; };

  environment.pathsToLink = [
    "/share/xfce4"
    "/share/themes"
    "/share/mime"
    "/share/desktop-directories"
    "/share/gtksourceview-2.0"
  ];

  hardware.opengl = {
    enable = true;
    setLdLibraryPath = true;
    package = pkgs.mesa_drivers;
  };

  services.xserver.enable = true;
  services.xserver.layout = "us";

  # modesetting: for fkms or kms vc4 drivers
  services.xserver.videoDrivers = [ "modesetting" ];
  # fbdev: for no GPU driver enabled.
  # services.xserver.videoDrivers = [ "fbdev" ];

  # Enable Lightdm
  services.xserver.displayManager.lightdm = {
    enable = true;
    greeters.gtk = {
      theme.package = pkgs.zuki-themes;
      theme.name = "Zukitre";
    };
  };

  services.xserver.desktopManager.xfce = {
    enable = true;
  };
}

```
**Expected behavior**

Expected build to succeed - probably, xext needs to be added as a dependency of gst-plugins-base.

**Notify maintainers**

@matthewbauer @nh2

**Metadata**

 - system: `"aarch64-linux"`
 - host os: `Linux 5.4.72-v8, NixOS, 20.09.1500.edb26126d98 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-21.03pre249162.1dc37370c48"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/102023
