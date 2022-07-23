From: "jtremesay" <jtremesay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: error when setting console keymap to fr-bepo
Date: Sat, 23 Jul 2022 19:26:10 +0000
Message-ID: <182631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182631
X-GitHub-Login: jtremesay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When I try to set the keymap to [BÉPO](https://en.wikipedia.org/wiki/B%C3%89PO) with `console.keyMap = "fr-bepo";`, I get the following error:
```console
$ nixos-rebuild switch
building Nix...
building the system configuration...
these 4 derivations will be built:
  /nix/store/zdkmwwkk00b6ayhzin6npxk6gi5gz8p0-keymap.drv
  /nix/store/wlbwm3692p0k4q1nhksqjh8ikhvkmic8-stage-1-init.sh.drv
  /nix/store/14gw67nhyzzsh4hy4i9b7nxva5l9brf4-initrd-linux-5.15.55.drv
  /nix/store/kn8w2a156yiy6fbwm3vk411gknnnb10n-nixos-system-music-22.05.1928.e3583ad6e53.drv
building '/nix/store/zdkmwwkk00b6ayhzin6npxk6gi5gz8p0-keymap.drv'...
unknown keysym 'endash'
lk_add_key called with bad keycode -1
error: builder for '/nix/store/zdkmwwkk00b6ayhzin6npxk6gi5gz8p0-keymap.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/wlbwm3692p0k4q1nhksqjh8ikhvkmic8-stage-1-init.sh.drv' failed to build
error: 1 dependencies of derivation '/nix/store/14gw67nhyzzsh4hy4i9b7nxva5l9brf4-initrd-linux-5.15.55.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kn8w2a156yiy6fbwm3vk411gknnnb10n-nixos-system-music-22.05.1928.e3583ad6e53.drv' failed to build

```
My root partition is in an encrypted LUKS partition and it's not very practical to type the passphrase with the wrong keymap… X keymap works well.

### Steps To Reproduce

1. set `console.keyMap` to `"fr-bepo"` in `/etc/nixos/configuration.nix`
2. rebuild the system with `nixos-build switch`

### Expected behavior

I expected to have no error and a console configured with a BÉPO keymap.

### Additional context

`/etc/nixos/configuration.nix`:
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

  # Bootloader.
  boot.initrd.luks.devices.musiclvm = {
    device = "/dev/disk/by-uuid/af8fb5be-c874-439a-b855-dc969da68646";
    allowDiscards = true;
    bypassWorkqueues = true;
  };
  
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.efi.efiSysMountPoint = "/boot/efi";

  networking.hostName = "music"; # Define your hostname.
  networking.domain = "slaanesh.org";

  # Enable networking
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "Europe/Paris";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.utf8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "fr_FR.utf8";
    LC_IDENTIFICATION = "fr_FR.utf8";
    LC_MEASUREMENT = "fr_FR.utf8";
    LC_MONETARY = "fr_FR.utf8";
    LC_NAME = "fr_FR.utf8";
    LC_NUMERIC = "fr_FR.utf8";
    LC_PAPER = "fr_FR.utf8";
    LC_TELEPHONE = "fr_FR.utf8";
    LC_TIME = "fr_FR.utf8";
  };

  # Enable the X11 windowing system.
  services.xserver.enable = true;

  # Enable the KDE Plasma Desktop Environment.
  services.xserver.displayManager.sddm.enable = true;
  services.xserver.desktopManager.plasma5.enable = true;

  # Configure keymap in X11
  services.xserver = {
    layout = "fr";
    xkbVariant = "bepo";
  };

  # Configure console keymap
  #console.keyMap = "fr";
  console.keyMap = "fr-bepo";
  #console.useXkbConfig = true;

  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Enable sound with pipewire.
  sound.enable = true;
  hardware.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    #jack.enable = true;

    # use the example session manager (no others are packaged yet so this is enabled by default,
    # no need to redefine it in your config for now)
    #media-session.enable = true;
  };

  # Enable touchpad support (enabled default in most desktopManager).
  # services.xserver.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.killruana = {
    isNormalUser = true;
    description = "killruana";
    extraGroups = [ "networkmanager" "wheel" ];
  };

  # Enable automatic login for the user.
  services.xserver.displayManager.autoLogin.enable = true;
  services.xserver.displayManager.autoLogin.user = "killruana";

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
  ];

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "22.05"; # Did you read the comment?

}
```
`/etc/nixos/hardware-configuration.nix `:
```
# Do not modify this file!  It was generated by ‘nixos-generate-config’
# and may be overwritten by future invocations.  Please make changes
# to /etc/nixos/configuration.nix instead.
{ config, lib, pkgs, modulesPath, ... }:

{
  imports =
    [ (modulesPath + "/installer/scan/not-detected.nix")
    ];

  boot.initrd.availableKernelModules = [ "xhci_pci" "ahci" "usb_storage" "sd_mod" ];
  boot.initrd.kernelModules = [ "dm-snapshot" ];
  boot.kernelModules = [ "kvm-intel" ];
  boot.extraModulePackages = [ ];

  fileSystems."/" =
    { device = "/dev/disk/by-uuid/ef190597-4747-4a68-9aaa-ba51a90cc353";
      fsType = "ext4";
    };

  fileSystems."/boot" =
    { device = "/dev/disk/by-uuid/3bc15860-47df-428f-b2e9-7ddc4833a045";
      fsType = "ext4";
    };

  fileSystems."/boot/efi" =
    { device = "/dev/disk/by-uuid/A739-07A6";
      fsType = "vfat";
    };

  swapDevices =
    [ { device = "/dev/disk/by-uuid/82e20318-f123-4420-b396-a88af42f3dc3"; }
    ];

  # Enables DHCP on each ethernet and wireless interface. In case of scripted networking
  # (the default) this is the recommended approach. When using systemd-networkd it's
  # still possible to use this option, but it's recommended to use it in conjunction
  # with explicit per-interface declarations with `networking.interfaces.<interface>.useDHCP`.
  networking.useDHCP = lib.mkDefault true;
  # networking.interfaces.enp0s31f6.useDHCP = lib.mkDefault true;
  # networking.interfaces.wlp4s0.useDHCP = lib.mkDefault true;

  powerManagement.cpuFreqGovernor = lib.mkDefault "powersave";
  hardware.cpu.intel.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
}
```
### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[killruana@music:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.55, NixOS, 22.05 (Quokka), 22.05.1928.e3583ad6e53`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(killruana): `""`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/182631
