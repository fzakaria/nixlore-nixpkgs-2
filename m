From: "nerdbude" <nerdbude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Can=E2=80=99t_login_as_user_with_LightDM?=
Date: Sun, 03 Jul 2022 20:47:37 +0000
Message-ID: <180016.c1173169005@nixpkgs.nixlore.dev>
In-Reply-To: <180016@nixpkgs.nixlore.dev>
References: <180016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180016#issuecomment-1173169005
X-GitHub-Login: nerdbude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No I can't use startx. startx brings also errors but it never worked since beginning. 
I use XMonad since two years now without any problems until now. 
Here is my configurations.nix: 

```
# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Set your time zone.
  time.timeZone = "Europe/Berlin";

  # Automatic remove old unused packages
  nix.gc = {
	automatic = true;
	dates = "daily";
	options = "--delete-older-than 30d";
  }; 

  # Limit Bootoptions to 5
  boot.loader.systemd-boot.configurationLimit = 5; 

  # Deduplicate nix-store filebase
  nix.optimise.automatic = true;

  networking.useDHCP = false;
  networking.interfaces.enp0s31f6.useDHCP = true;
  networking.interfaces.wlp4s0.useDHCP = true;
  networking.wireless.userControlled.enable = true;
  # Configure keymap in X11
  services.xserver.enable = true;
  services.xserver.layout = "de";
  services.xserver.xkbOptions = "eurosign:e";
  services.xserver.windowManager.xmonad.enable = true;
  services.xserver.windowManager.xmonad.enableContribAndExtras = true;
  services.xserver.autorun = false;
  
  programs.zsh.enable = true;
  # Enable sound.
  # sound.enable = true;
  # hardware.pulseaudio.enable = true;

  # Enable touchpad support (enabled default in most desktopManager).
  services.xserver.libinput.enable = true;
  
  # Sound
  services.jack = {
	jackd.enable = true;
	alsa.enable = false;
	loopback = {
		enable = true;
	};
  };

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.pho = {
     isNormalUser = true;
     extraGroups = [ "wheel" ]; # Enable ‘sudo’ for the user.
     shell = pkgs.zsh;
   };

  # FONTS
  fonts.fonts = with pkgs; [
	ibm-plex
	google-fonts
	noto-fonts
  ];
  
  # AUTOUPGRADE NIXOS
  system.autoUpgrade.enable = false;
  system.autoUpgrade.allowReboot = false;


  # List packages installed in system profile. To search, run:
  # $ nix search wget
  # environment.systemPackages = with pkgs; [
  #   wget vim
  #   firefox
  # ];
  system.stateVersion = "20.09"; # Did you read the comment?

}
```
Thanks for your help :)
