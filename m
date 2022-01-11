From: "MichaelAkvo" <MichaelAkvo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tuxedo-keyboard module isn't loaded after install
Date: Tue, 11 Jan 2022 09:58:35 +0000
Message-ID: <154483.c1009780625@nixpkgs.nixlore.dev>
In-Reply-To: <154483@nixpkgs.nixlore.dev>
References: <154483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154483#issuecomment-1009780625
X-GitHub-Login: MichaelAkvo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the entire thing

```
# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, lib, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.grub = {
    efiInstallAsRemovable = true;
    enableCryptodisk = true;
    useOSProber = true;
  };
  boot.loader.efi.efiSysMountPoint = "/boot/efi";
  boot.initrd.preFailCommands = 
    "echo dev mapper\n" +
    "ls -l /dev/mapper\n" +
    "echo dev UUID\n" +
    "ls -l /dev/disk/by-uuid\n"
  ;

  # networking.hostName = "nixos"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "Europe/Amsterdam";

  # The global useDHCP flag is deprecated, therefore explicitly set to false here.
  # Per-interface useDHCP will be mandatory in the future, so this generated config
  # replicates the default behaviour.
  networking.useDHCP = false;
  networking.interfaces.enp2s0.useDHCP = true;
  networking.interfaces.wlo1.useDHCP = true;

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Select internationalisation properties.
  # i18n.defaultLocale = "en_US.UTF-8";
  # console = {
  #   font = "Lat2-Terminus16";
  #   keyMap = "us";
  # };

  # Enable the X11 windowing system.
  services.xserver.enable = true;


  # Enable the Plasma 5 Desktop Environment.
  services.xserver.displayManager.sddm.enable = true;
  services.xserver.displayManager.autoLogin.enable = true;
  services.xserver.displayManager.autoLogin.user = "michael";
  services.xserver.desktopManager.plasma5.enable = true;
  

  # Configure keymap in X11
  # services.xserver.layout = "us";
  # services.xserver.xkbOptions = "eurosign:e";

  # Enable CUPS to print documents.
  # services.printing.enable = true;

  # Enable sound.
  sound.enable = true;
  hardware.pulseaudio.enable = true;

  # Enable touchpad support (enabled default in most desktopManager).
  # services.xserver.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.michael = {
    isNormalUser = true;
    home = "/home/michael";
    extraGroups = [
        "wheel"
        "networkmanager"
        "docker"
    ]; # Enable ‘sudo’ for the user.
  };

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    git
    vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
    wget
    firefox
    chromium
    kate
    keepassxc
    libsForQt5.plasma-nm
    libsForQt5.kwalletmanager
    linuxPackages.tuxedo-keyboard
    jetbrains.pycharm-professional
    element-desktop
    docker-compose
    syncthingtray
    xautomation
    xbindkeys
    xbindkeys-config
    # hardware packages
    lm_sensors
    linuxPackages.tuxedo-keyboard
  ];
  nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
    "pycharm-professional"
  ];

  virtualisation.docker.enable = true;

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "21.11"; # Did you read the comment?

}
```

and **hardware-configuration**

```
# Do not modify this file!  It was generated by ‘nixos-generate-config’
# and may be overwritten by future invocations.  Please make changes
# to /etc/nixos/configuration.nix instead.
{ config, lib, pkgs, modulesPath, ... }:

{
  imports =
    [ (modulesPath + "/installer/scan/not-detected.nix")
    ];

  boot.initrd.availableKernelModules = [ "nvme" "xhci_pci" "usb_storage" "sd_mod" "rtsx_pci_sdmmc" ];
  boot.initrd.kernelModules = [ ];
  boot.initrd.supportedFilesystems = [ "btrfs" ];
  boot.kernelModules = [ "kvm-amd" ];
  boot.extraModulePackages = [ ];

  # Root
  boot.initrd.luks.devices."cr_root".device = "/dev/disk/by-uuid/addf4189-1770-4575-ae52-4a46d51eebdf";
  fileSystems."/".device = "/dev/mapper/cr_root";
  #fileSystems."/".device = "/dev/disk/by-uuid/b862b21d-cf43-469f-95d7-ae51098bfb9f";

  fileSystems."/boot/efi/".device = "/dev/disk/by-uuid/6FB6-5F64" ;
  fileSystems."/boot/efi/".mountPoint = "/boot/efi";

  # Home
  boot.initrd.luks.devices."cr_home".device = "/dev/disk/by-uuid/69f8d66f-45d1-4047-8161-841dc704128a";
  fileSystems."/home".device = "/dev/mapper/cr_home";
  #fileSystems."/home".device = "/dev/disk/by-uuid/0175d2f8-aa4a-487c-bbc4-990624a59c1e";
  
  # Swap
  boot.initrd.luks.devices."cr_swap".device = "/dev/disk/by-uuid/863d9154-aeca-4e01-bc10-532cd2c59517";

  swapDevices = [
        { device = "/dev/mapper/cr_swap" ; }
        #{ device = "/dev/disk/by-uuid/ea99d871-f581-47ce-bb23-4065799cf803" ; }
  ];

}
```
