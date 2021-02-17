From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Doas and Sudo broken on nixos.
Date: Wed, 17 Feb 2021 23:07:35 +0000
Message-ID: <113530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113530
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I have recently installed a nixos system and had some trouble with sudo and doas.
**sudo** gives this error: ``sudo: /run/current-system/sw/bin/sudo must be owned by uid 0 and have the setuid bit set``
**doas** gives this: ``doas: not installed setuid``
su also doesn't work. It always says authentication failure... not sure if that is related.
I can login as root fine if i open another tty

I have both sway and plasma5 installed. It happens always in sway and sometimes in plasma5.
The weird thing is that some applications work and some don't. I first noticed the problem because Konsole terminal would have that error when sudoing but Kitty would not.

**As for my sudo/security config:**
Initially i just had the line ``security.sudo.enable=true;``
I have mucked around and now have:
``` nix
  users.users.eli = {
    isNormalUser = true;
    shell = pkgs.fish;
    extraGroups = [ "wheel" "docker" ]; # Enable ‘sudo’ for the user.
  };
  security.sudo.enable=true;
  security.doas.enable=true;
security.doas.extraRules = [{
    users = [ "eli" ];
    keepEnv = true;
}];
```
**To Reproduce**
Steps to reproduce the behavior:
Frankly i have no idea.
i have home manager installed.
i have a few applications.
and the code above for my security settings.

**Expected behavior**
i expect to be abel to use sudo and doas

**Additional context**
My full nix configuration:

  My full config```nix
# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, ... }:
let unstable = import <nixos-unstable> { config = { allowUnfree = true; }; };

in {
  imports = [ # Include the results of the hardware scan.
    ./hardware-configuration.nix
  ];

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.supportedFilesystems = [ "ntfs" ];

  networking.hostName = "eli-nixos"; # Define your hostname.
  #networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Set your time zone.
  time.timeZone = "Australia/Brisbane";

  # The global useDHCP flag is deprecated, therefore explicitly set to false here.
  # Per-interface useDHCP will be mandatory in the future, so this generated config
  # replicates the default behaviour.
  networking.useDHCP = false;
  networking.interfaces.eno1.useDHCP = true;
  networking.interfaces.wlp6s0.useDHCP = true;

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Select internationalisation properties.
  # i18n.defaultLocale = "en_US.UTF-8";
  # console = {
  #   font = "Lat2-Terminus16";
  #   keyMap = "us";
  # };

  # Enable the Plasma 5 Desktop Environment.
  services.xserver.enable = true;
  services.xserver.displayManager.sddm.enable = true;
  services.xserver.desktopManager.plasma5.enable = true;
 programs.sway = {
  enable = true;
  wrapperFeatures.gtk = true; # so that gtk works properly
  extraPackages = with pkgs; [
    swaylock
    waybar
    swayidle
    wayvnc
    wl-clipboard
    mako # notification daemon
    wofi # Dmenu is the default in the config but i recommend wofi since its wayland native
  ];
  };
  # Remote desktop
  services.xrdp.enable = true;
  # change this if install sway
  services.xrdp.defaultWindowManager = "sway";
#  networking.firewall.allowedTCPPorts = [ 3389 ];

  # Configure keymap in X11
  # services.xserver.layout = "us";
  # services.xserver.xkbOptions = "eurosign:e";
  #--This enables caps2esc--
  services.interception-tools.enable = true;
  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Enable sound.
  sound.enable = true;
  hardware.pulseaudio.enable = true;

  # Enable touchpad support (enabled default in most desktopManager).
  # services.xserver.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.eli = {
    isNormalUser = true;
    shell = pkgs.fish;
    extraGroups = [ "wheel" "docker" ]; # Enable ‘sudo’ for the user.
  };
  security.sudo.enable=true;
  security.doas.enable=true;
security.doas.extraRules = [{
    users = [ "eli" ];
    keepEnv = true;
}];

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  nixpkgs.config.allowUnfree = true;
  environment.systemPackages = with pkgs; [
    # SYSTEM STUFF
    htop
    fish
    kitty
    git
    wget
    zip
   # caps2esc
    # NIXOS
    home-manager
    appimage-run
    nixfmt
    # EDITORS
    emacs
    unstable.vscode
    vim
    neovim
    firefox
    unstable.obsidian
    #TOOLS for work:
    remmina

    # FILESYSTEM
    fuse
   # Development
    unstable.dotnet-sdk_5
    unstable.rustup
  ];
  systemd.packages=[pkgs.sparkleshare];

  #======FONTS=======
  fonts.fonts = with pkgs; [
    pkgs.emacs-all-the-icons-fonts
    overpass
    ibm-plex
    noto-fonts
    noto-fonts-cjk
    noto-fonts-emoji
    liberation_ttf
    fira-code
    fira-code-symbols
    mplus-outline-fonts
    dina-font
    proggyfonts
    jetbrains-mono
  ];
  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  networking.firewall.enable = false;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "20.09"; # Did you read the comment?

}

  ```
**Notify maintainers**
@edolstra
@cole-h
@cstrahan

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
``` bash
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/qgbwdnk91rk26b5bkd6qv5r6c2v733kb-bash-interactive-4.4-p23-dev
copying path '/nix/store/qgbwdnk91rk26b5bkd6qv5r6c2v733kb-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.96, NixOS, 20.09.3087.2394284537b (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(eli): `"home-manager-20.09"`
 - channels(root): `"nixos-20.09.3087.2394284537b, nixos-unstable-21.03pre269343.758b29b5a28"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: sudo, doas
```
Thankyou very much for nay help :)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/113530
