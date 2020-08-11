From: "AntonLydike" <AntonLydike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 20.3 initrd.network.ssh Dropbear does not find SSH host key
Date: Tue, 11 Aug 2020 10:31:39 +0000
Message-ID: <95166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95166
X-GitHub-Login: AntonLydike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
dropbear initrd ssh doesn't find host keys

**To Reproduce**
Steps to reproduce the behavior:
1. enable ssh in initrd:
  ```
  boot.initrd.availableKernelModules = [ "igb" ];
  boot.initrd.network = {
    enable = true;
    ssh = {
      enable = true;
      port = 2222;
      authorizedKeys = [ "ecdsa-sha2-nistp256 <key>" ];
      hostECDSAKey = /etc/nixos/host_ecdsa_key;
    };
    postCommands = ''
      echo 'cryptsetup-askpass' >> /root/.profile
    '';
  };
  ```
2. generate a host key `nix run nixpkgs.dropbear -c dropbearkey -t ecdsa -f host_ecdsa_key`
3. build the config and reboot

**Expected behavior**
dropbear should find the ecdsa host key and start on port 2222

**screenshot**
![boot image](https://i.imgur.com/Sqmx8MK.jpg)

**Additional context**
I suspect that `boot.initrd.secrets` is at least partly broken. I unpacked the built initrd image and the host key is not packaged there (nor anywhere in `/boot/kernels`), although I have to admit that I don't really know how this should work.

All my boot and networking config (as requested)
```nix
{ config, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  # Use the systemd-boot EFI boot loader.
  fileSystems.boot.device = "/dev/disk/by-uuid/<uuid>";
  fileSystems.boot.mountPoint = "/boot";

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.efi.efiSysMountPoint = "/boot/EFI";
  boot.loader.grub = {
    enable = true;
    device = "nodev";
    version =   2;
    efiSupport = true;
    enableCryptodisk = true;
    useOSProber = true;
  };
  boot.initrd.luks.devices.root = {
    device = "/dev/disk/by-uuid/<uuid>";
    preLVM = true;
    allowDiscards = true;
  };
  # enable ssh in initrd
  boot.initrd.availableKernelModules = [ "igb" ];
  boot.initrd.network = {
    enable = true;
    ssh = {
      enable = true;
      port = 2222;
      authorizedKeys = [ "ecdsa-sha2-nistp256 <key>" ];
      hostECDSAKey = /etc/nixos/host_ecdsa_key;
    };
    postCommands = ''
      echo 'cryptsetup-askpass' >> /root/.profile
    '';
  };

  boot.tmpOnTmpfs = true;

  networking.hostName = "hostname"; # Define your hostname.
  networking.networkmanager = {
    enable = true;
  };
  networking.nameservers = [
      "192.168.0.1"
      "194.150.168.168"
      "212.82.226.212"
      "1.1.1.1"
  ];

  networking.wireless.enable = false;  # Enables wireless support via wpa_supplicant.

  networking.interfaces.enp10s0.useDHCP = true;
  # other settings
```
**Notify maintainers**
@abbradar

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.54, NixOS, 20.03.2685.977000f149b (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.2685.977000f149b, nixos-unstable-20.09pre225264.683c68232e9"`
 - channels(anton): `"nixos-unstable-20.09pre236721.840c782d507, nixos-20.03.2685.977000f149b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: 
# a list of nixos modules affected by the problem
module: boot.initrd.network.ssh
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95166
