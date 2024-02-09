From: "cmacrae" <cmacrae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 5 support
Date: Fri, 09 Feb 2024 16:17:38 +0000
Message-ID: <260754.c1936211154@nixpkgs.nixlore.dev>
In-Reply-To: <260754@nixpkgs.nixlore.dev>
References: <260754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-1936211154
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for all the useful conversation had here and resources put together! I was able to get NixOS installed with relative ease on my Pi 5 yesterday, which has now replaced my previous NixOS Pi 4 as a DHCP, DNS, WireGuard, and nginx server for my network and has been working great, much more performant :sparkles:

I figured I'd share a little bit of my experience here in case it helps others.
For the most part, I followed @RyanGibb's [handy overview](https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-1908664693) to get going. The only difference really is that I made sure to set the ESP property on the first partition of the SD card with  parted:
```
parted /dev/mmcblk0 -s set 1 esp on
```
Then proceeded with the mounting. Generate the config.  Edit the config to what should roughly be a minimal working system:

configuration.nix
```nix
{ config, lib, pkgs, ... }:

{
  imports = [ ./hardware-configuration.nix ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = false;

  networking.hostName = "rpi5"; # Define your hostname.
  networking.wireless.iwd = {
    enable = true;
    settings.General.EnableNetworkConfiguration = true;
  };

  time.timeZone = "Europe/London";

  environment.systemPackages = with pkgs; [
    vim
    curl
    git
  ];

  # just for access after install to continue provisioning
  services.openssh.enable = true;
  services.openssh.settings.PermitRootLogin = "yes";

  networking.firewall.enable = false;

  system.stateVersion = "23.11";

}
```
hardware-configuration.nix
```nix
{ config, lib, pkgs, modulesPath, ... }:

{
  imports =
    [
      (modulesPath + "/installer/scan/not-detected.nix")
    ];

  boot.initrd.availableKernelModules = [ "usbhid" "usb_storage" ];
  boot.initrd.kernelModules = [ ];
  boot.kernelModules = [ ];
  boot.kernelPackages = (import (builtins.fetchTarball https://gitlab.com/vriska/nix-rpi5/-/archive/main.tar.gz)).legacyPackages.aarch64-linux.linuxPackages_rpi5;
  boot.extraModulePackages = [ ];

  fileSystems."/" =
    {
      device = "/dev/disk/by-uuid/ecb26648-686e-403c-a415-406ac554653d";
      fsType = "ext4";
    };

  fileSystems."/boot" =
    {
      device = "/dev/disk/by-uuid/0CAE-25FE";
      fsType = "vfat";
    };

  swapDevices = [ ];

  networking.useDHCP = lib.mkDefault true;

  nixpkgs.hostPlatform = lib.mkDefault "aarch64-linux";
}
```
Made sure to set `boot.loader.efi.canTouchEfiVariables = false;` and set `boot.kernelPackages` to use @leo60228's kindly provided flake output.

**Before continuing with the install**, here's what others may find particularly useful: the Pi is going to take a *loooooong* time to compile the kernel. If, like me, you happen to be using NixOS on another, more ample aarch64 system (I'm running NixOS with Asahi on an M2 MacBook Air), you can just build your Pi's system closure on that and then copy it to the installer's Nix store:

1. `sshd` should be on already for the nixos-installer environment, but if it's not, start it
2. set a password for the root user (`sudo -i` to get a root shell)
3. On your other aarch64 system, make sure you replicate the minimal "bootstrap" config for your Pi. I just defined a `nixosConfiguration` for my Pi in my flake with the config I laid out above
4. Build the system closure for the Pi on your more ample system. For me, with `rpi5` being the name of the `nixosConfiguration` in my flake, that looked like:
```
nix build -L .#nixosConfigurations.rpi5.config.system.build.toplevel
```
*(if you have problems with impurity because of flakes, either pass `--impure` or include the kernel flake as an input and reference the package that way)*

5. Wait for the build to complete, grab some tea or a coffee :coffee:
6. When the build is done, copy the results to the nixos-installer's Nix store:
```
nix copy -s --to ssh://root@<IP of your running nixos-installer> ./result 
```
7. Once the copy completes, you can run `nixos-install` as usual - all the results have already been built, so it'll only need to do a few more bootstrapping steps and copying things around
8. Finish the install as usual (set the root password, etc.)
9. Reboot and follow the steps @RyanGibb illustrated to move off ACPI
10. Proceed to save settings, remove your installer USB so it's just the SD card left, use the boot manager to try booting that, it'll prompt you to "Reset". Answer 'Y' and soon you'll, hopefully :crossed_fingers:, be greeted by the systemd boot menu

I appreciate that's a bit of a :brain: dump, so please feel free to ask for any clarification on the above steps.

One other curiosity I had before I did the install was if ethernet worked once booted to NixOS with the vendor kernel and Device Tree/System Table mode. It wasn't clear to me based on comments/info available if it would. For anyone wondering: it does :)
