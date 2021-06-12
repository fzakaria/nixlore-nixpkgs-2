From: "zeratax" <zeratax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpv crashes when started in fullscreen with vulkan
Date: Sat, 12 Jun 2021 05:24:04 +0000
Message-ID: <126638.c860001891@nixpkgs.nixlore.dev>
In-Reply-To: <126638@nixpkgs.nixlore.dev>
References: <126638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126638#issuecomment-860001891
X-GitHub-Login: zeratax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GPU: NVIDIA GeForce RTX 2080 Ti
DE: Plasma 5.21.5

 configuration.nix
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
  services.xserver.displayManager.sddm.enable = true;
  services.xserver.desktopManager.plasma5.enable = true;
  # services.xserver.desktopManager.gnome3.enable = true;
  # https://github.com/NixOS/nixpkgs/issues/75867#issuecomment-591648489
  programs.ssh.askPassword = lib.mkForce "${pkgs.libsForQt5.ksshaskpass.out}/bin/ksshaskpass";
  services.xserver.windowManager.i3.enable = true;
  services.xserver.displayManager.defaultSession = "plasma";

  # Enable color calibration
  services.colord.enable = lib.mkIf config.services.xserver.enable true;
  services.pcscd.enable = lib.mkIf config.services.xserver.enable true;

  users.users.kaine = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" "docker" ];
    openssh.authorizedKeys.keys = [
      "ssh-rsa xxxx"
    ];
  };
  system.stateVersion = "21.05"; # Did you read the comment?

}
```
**Edit:** @Artturin wow yeah I switched to gnome on x and there it works
