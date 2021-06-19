From: "zeratax" <zeratax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome crashes instantly using wayland
Date: Sat, 19 Jun 2021 21:36:59 +0000
Message-ID: <127501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127501
X-GitHub-Login: zeratax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
when logging in from sddm into gnome with wayland, the screen just goes black for a few seconds and then sddm restarts.

**To Reproduce**

1. enable both gnome and sddm
```nix
services.xserver.displayManager.sddm.enable = true;
services.xserver.desktopManager.gnome.enable = true;
```
2. logout or reboot
3. select Gnome (Wayland)
4. login

**Expected behavior**
gnome starts normally

**Additional context**
here's a log of my display-manager from that boot. after wayland probably crashed i switched to tty1 to get this log.
[display-manager.log](https://github.com/NixOS/nixpkgs/files/6681368/display-manager.log)

 configuration.nix:
```nix
{ config, pkgs, lib, ... }:
let
  nixos-unstable = import <nixos-unstable> { };
in
{
  imports =
    [
      ./hardware-configuration.nix
      <nixos-hardware/common/pc/ssd>
      <nixos-hardware/common/cpu/intel>
    ] ++ lib.optionals (builtins.pathExists ./cachix.nix) [ ./cachix.nix ];

  ################### Hardware Stuff ###################
  hardware.enableRedistributableFirmware = true;

  # Enable sound.
  sound.enable = true;
  hardware.pulseaudio.enable = true;
  hardware.bluetooth.enable = true;

  hardware.steam-hardware.enable = true;

  ################### Boot Loader ###################
  # boot.loader.systemd-boot.enable = true;
  boot.loader = {
    efi = {
      canTouchEfiVariables = false;
      efiSysMountPoint = "/boot";
    };
    grub = {
      devices = [ "nodev" ];
      enable = true;
      efiInstallAsRemovable = true;
      efiSupport = true;
      version = 2;
      useOSProber = true;
    };
  };

  ################### Nixpkgs Overwrites ###################
  nixpkgs.overlays = [
  ];

  nixpkgs.config.allowUnfree = true;

  nixpkgs.config.packageOverrides = pkgs: {
    # amdvlk = nixos-unstable.amdvlk;
    mullvad-vpn = nixos-unstable.mullvad-vpn;
  };

  ################### Networking ###################
  networking.hostName = "gestalt";
  networking.networkmanager.enable = true;

  networking.useDHCP = false;
  networking.interfaces.eno1.useDHCP = true;

  ################### l10n ###################
  console = {
    font = "Lat2-Terminus16";
    keyMap = "us";
  };

  # i18n = {
  #   defaultLocale = "en_US.UTF-8";
  #   # This enables "fcitx" as your IME.  This is an easy-to-use IME.  It supports many different input methods.
  #   inputMethod.enabled = "fcitx";

  #   # This enables "mozc" as an input method in "fcitx".  This has a relatively
  #   # complete dictionary.  I recommend it for Japanese input.
  #   inputMethod.fcitx.engines = with pkgs.fcitx-engines; [ mozc ];
  # };

  fonts.fonts = with pkgs; [
    noto-fonts
    noto-fonts-cjk
    noto-fonts-emoji
    noto-fonts-extra
  ];

  fonts.fontconfig.defaultFonts = {
    monospace = [
      "DejaVu Sans Mono"
      "IPAGothic"
    ];
    sansSerif = [
      "DejaVu Sans"
      "IPAPGothic"
    ];
    serif = [
      "DejaVu Serif"
      "IPAPMincho"
    ];
  };

  # Set your time zone.
  time.timeZone = "Europe/Berlin";

  ################### User Enviroment ###################
  environment.systemPackages = with pkgs; [
    curl
    git
    ntfs3g
    vim
    wget
  ] ++ lib.lists.optionals config.services.xserver.desktopManager.plasma5.enable [
    libsForQt5.akonadi-search
    ark
  ] ++ lib.lists.optionals config.services.xserver.enable [
    firefox
  ];

  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = true;
  };

  virtualisation.docker.enable = true;

  # List services that you want to enable:
  services.udev.packages = [
    pkgs.yubikey-personalization
    pkgs.libu2f-host
  ];
  services.mullvad-vpn.enable = true;

  # Enable the OpenSSH daemon.
  services.openssh.enable = true;

  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Enable keyring cos stuff like vscode uses it
  services.gnome.gnome-keyring.enable = true;

  # Enable the X11 windowing system.
  services.xserver.enable = true;
  services.xserver.layout = "us";
  services.xserver.xkbVariant = "intl";
  services.xserver.xkbOptions = "eurosign:e";

  services.xserver.videoDrivers = [
    "nvidia"
  ];

  ################### X Server Stuff ###################
  # Enable the KDE Desktop Environment.
  services.xserver.displayManager.gdm.enable = true;
  services.xserver.desktopManager.plasma5.enable = true;
  services.xserver.desktopManager.gnome.enable = true;
  # https://github.com/NixOS/nixpkgs/issues/75867#issuecomment-591648489
  programs.ssh.askPassword = lib.mkForce "${pkgs.libsForQt5.ksshaskpass.out}/bin/ksshaskpass";
  services.xserver.windowManager.i3.enable = true;
  services.xserver.displayManager.defaultSession = "plasma5";

  # Enable color calibration
  services.colord.enable = lib.mkIf config.services.xserver.enable true;
  services.pcscd.enable = lib.mkIf config.services.xserver.enable true;

  users.users.kaine = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" "docker" ];
    openssh.authorizedKeys.keys = [
      "ssh-rsa AAAAB3NzaC1yc2EAAAABJQAAAQEA5K62E/ZFLEOIQmzKClxVAP5GmR+6ir+hWxPxK9XfvMZtTtCcnhXBnXNfQlSrX301INy9DiVfN+bRYHS3LU7TUfEcd6E5iwCOH6o9nRVZS7IkJDN/cw0m3co7cFeoayNZylIeACVfM7DwBjzzOXMV3T4hN5LbHkpv63CNTTTQqBaak+CZBQFmzMgIYGiEAi5a3yzZFpVh46JkaasDO2C9SfTNBIuCfaUIAbMbXb09B6FsirBdhndEI2fpT+1jYM0PUeqnxDbYuv5UDwDgKADo/HBAid1X4srJZzMjcnFjtwrazk3/DzyICnZM4R6xuw4cOYiDgfbfYsLYaT70YqFPUw=="
    ];
  };
  system.stateVersion = "21.05"; # Did you read the comment?

}
```
with gdm i don't know how to select whether to use x11 or wayland?
(btw sddm doesn't seem to check if `services.xserver.displayManager.defaultSession` is correct, e.g. doesn't complain about  `plasma` instead of `plasma5`?)

**Notify maintainers**
@NixOS/gnome

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.43, NixOS, 21.05.1076.bad3ccd099e (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"nixos-21.05.1076.bad3ccd099e, nixos-hardware, nixos-unstable-21.11pre295280.fa0326ce523"`
 - channels(kaine): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - gnome-desktop
# a list of nixos modules affected by the problem
module:
  - services.gnome
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/127501
