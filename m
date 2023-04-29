From: "mgrzybek" <mgrzybek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS - Using a dedicated ZFS dataset for /nix/store fails on initial install
Date: Sat, 29 Apr 2023 18:04:24 +0000
Message-ID: <228960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228960
X-GitHub-Login: mgrzybek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use the last NixOS installation ISO
2. Use the provided configuration
```nix
{ config, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  # Build everything from sources
  nix.extraOptions = ''
    substitute = true
  '';

  # ZFS at boot
  # https://nixos.wiki/wiki/ZFS
  # https://openzfs.github.io/openzfs-docs/Getting%20Started/NixOS/Root%20on%20ZFS.html
  boot.supportedFilesystems = with pkgs ;[ "zfs" ];
  networking.hostId = "606eeed7";

  # Only the store can exec binaries
  fileSystems = {
    "/".options = [
                  "noexec"
          ];
    "/home" = {
      options = [
                        "noexec"
              ];
      fsType = "tmpfs";
    };
    "/nix".options = [
                  "noatime"
          ];
  };

  boot.loader = {
    efi = {
      canTouchEfiVariables = true;
    };
    grub = {
       enable = true;
       efiSupport = true;
       device = "nodev";
       configurationName = "Standard kernel";
    };
  };

  # Define your hostname.
  networking.hostName = "nixos";
  # Pick only one of the below networking options.
  networking.networkmanager.enable = false;

  # Set your time zone.
  time.timeZone = "Europe/Paris";

  # Users security
  users.mutableUsers = false;
  nix.settings.allowed-users = [ "@wheel" ];

  # Users tools
  programs.zsh.enable = true;
  users.defaultUserShell = pkgs.zsh;
  environment.shells = with pkgs ; [ zsh ];

  # Define a user account. Don't forget to set a password with ’passwd’.
  users.users.mathieu = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
    ];
    packages = with pkgs; [
      nload vim tmux tcpdump
      zsh
    ];
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIIkybLMMI3B5nNpr7lOBgxbcz06uQNe69d1elYnWQyPx mathieu"
    ];
  };

  systemd.services.home-mathieu = {
    enable = true;
    requiredBy = [ "openssh.service" ];
    serviceConfig = {
      ExecStart = "${pkgs.mount}/bin/mount -t tmpfs /home/mathieu ; /run/current-system/sw/bin/chown mathieu: /home/mathieu";
      ExecStop = "${pkgs.mount}/bin/unmount /home/mathieu";
      Type = "oneshot";
    };
  };

  # Sudo configuration
  security.sudo.execWheelOnly = true;
  security.sudo.wheelNeedsPassword = false;

  # Auditing
  security.auditd.enable = true;
  security.audit.enable = true;
  security.audit.rules = [
    "-a exit,always -F arch=b64 -S execve"
  ];

  # Rip out default packages
  environment.defaultPackages = [];

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  # policycoreutils is for load_policy, fixfiles, setfiles, setsebool, semodile, and sestatus.
  # optional: libselinux libsemanage
  environment.systemPackages = with pkgs; [

  ];

  # Enable the OpenSSH daemon.
  services.openssh = {
    enable = true;
    settings.PasswordAuthentication = true;
    settings.KbdInteractiveAuthentication = false;

    allowSFTP = false; # Don't set this if you need sftp
    extraConfig = ''
      AllowTcpForwarding yes
      X11Forwarding no
      AllowAgentForwarding no
      AllowStreamLocalForwarding no
      AuthenticationMethods publickey
    '';

  };

  # Set a hardened kernel
  # https://nixos.wiki/wiki/Linux_kernel
  # tell kernel to use SE Linux
  #  "enforcing=1"
  boot.kernelParams = [
  ];

  networking.firewall.allowedTCPPorts = [
  ];
  networking.firewall.allowedUDPPorts = [
  ];
  networking.firewall.enable = true;

  # Copy the NixOS configuration file and link it from the resulting system
  # (/run/current-system/configuration.nix). This is useful in case you
  # accidentally delete configuration.nix.
  system.copySystemConfiguration = true;

  system.stateVersion = "23.05";

}
```
3. Use the given hardware configuration:
```nix
{ config, lib, pkgs, modulesPath, ... }:

{
  imports = [ ];

  boot.initrd.availableKernelModules = [ "virtio_pci" "xhci_pci" "usb_storage" "usbhid" ];
  boot.initrd.kernelModules = [ ];
  boot.kernelModules = [ ];
  boot.extraModulePackages = [ ];

  fileSystems."/" =
    { device = "rpool/root/nixos";
      fsType = "zfs";
    };

  fileSystems."/nix/store" =
    { device = "rpool/root/nixos/nix/store";
      fsType = "zfs";
    };

  fileSystems."/nix" =
    { device = "rpool/root/nixos/nix";
      fsType = "zfs";
    };

  fileSystems."/boot" =
    { device = "/dev/disk/by-uuid/D471-DD80";
      fsType = "vfat";
    };

  swapDevices = [ ];

  # Enables DHCP on each ethernet and wireless interface. In case of scripted networking
  # (the default) this is the recommended approach. When using systemd-networkd it's
  # still possible to use this option, but it's recommended to use it in conjunction
  # with explicit per-interface declarations with `networking.interfaces.<interface>.useDHCP`.
  networking.useDHCP = lib.mkDefault true;
  # networking.interfaces.enp0s1.useDHCP = lib.mkDefault true;

  nixpkgs.hostPlatform = lib.mkDefault "aarch64-linux";
}
```
4. Start the installation process
```bash
[nixos@nixos:/mnt]$ sudo nixos-install --root /mnt --show-trace
copying channel...
building the configuration in /mnt/etc/nixos/configuration.nix...
/nix/store/57b993mqqzckjklfq38b21jl3pfmdxvi-nixos-system-nixos-23.05pre478807.373e9eb4c42
installing the boot loader...
setting up /etc...
updating GRUB 2 menu...
installing the GRUB 2 EFI boot loader into /boot...
Installing for arm64-efi platform.
Installation finished. No error reported.
umount: /mnt/nix/store: not mounted.

[nixos@nixos:/mnt]$
```
### Expected behavior
The installation process should umount `/mnt/nix/store` and then `/mnt/nix`.

### Additional context
* The root filesystem is ZFS.
* Thi virtual machine runs on ARM64 (native MacOS on M1, UTM.app)
```console
[nixos@nixos:~]$ zfs list
NAME                         USED  AVAIL     REFER  MOUNTPOINT
rpool                        957M  60.1G       96K  none
rpool/root                   956M  60.1G       96K  none
rpool/root/nixos             956M  60.1G      368K  legacy
rpool/root/nixos/nix         956M  60.1G      956M  legacy
rpool/root/nixos/nix/store    96K  60.1G       96K  legacy

[nixos@nixos:~]$ mount | grep mnt/nix
rpool/root/nixos/nix/store on /mnt/nix/store type zfs (rw,relatime,xattr,posixacl)
rpool/root/nixos/nix on /mnt/nix type zfs (rw,relatime,xattr,posixacl)

[nixos@nixos:~]$
```
### Notify maintainers

@roberth

### Metadata
```console
[nixos@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.26, NixOS, 23.05 (Stoat), 23.05pre478807.373e9eb4c42`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-23.05pre478807.373e9eb4c42"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


[nixos@nixos:~]$
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/228960
