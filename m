From: "FPtje" <FPtje@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS on Raspberry Pi 4 Model B | bluetoothctl issue: No default controller available
Date: Sun, 27 Nov 2022 21:22:26 +0000
Message-ID: <123725.c1328342974@nixpkgs.nixlore.dev>
In-Reply-To: <123725@nixpkgs.nixlore.dev>
References: <123725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123725#issuecomment-1328342974
X-GitHub-Login: FPtje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a newcomer to this issue. Today I was playing with my newly acquired Raspberry Pi 4B, 4GB and played around with this issue. I would like to confirm this bug with the current nixpkgs, and I would like to provide a summary of the current status:

My nixpkg revision is 5dc7114b7b256d217fe7752f1614be2514e61bb8. It's `nixpkgs-unstable`, pin updated at 27-11-2022.

I played with a couple of kernels. A summary is below:

## Raspberry Pi Kernel

Following the [wiki](https://nixos.wiki/wiki/NixOS_on_ARM/Raspberry_Pi_4) and the linked [nix.dev article](https://nix.dev/tutorials/installing-nixos-on-a-raspberry-pi) sets up an install using the generic aarch64 SD image. After following these guides, one ends up importing `nixos-hardware.nixosModules.raspberry-pi-4` from the [NixOS-hardware repo](https://github.com/NixOS/nixos-hardware). This setup will use the Linux kernel as provided by the Raspberry foundation (attribute name `pkgs.linuxPackages_rpi4`).

This setup has the following problems:

- Bluetooth does not work. The controller is not found. One can run `sudo btattach -B /dev/ttyAMA0 -P bcm` to get one step closer to something working, but it is still broken, as described above.
- Audio does not work: an analog device is detected, though no sound plays through it regardless of volume settings.

## Upstream kernel 5.15

One can use kernel 5.15, by setting `boot.kernelPackages = pkgs.linuxPackages;` (or `pkgs.linuxPackages_5_15` to be precise) in the NixOS config (as of 5dc7114b7b256d217fe7752f1614be2514e61bb8). This changes the following:

- Most options from `NixOS/nixos-hardware` stop working. Specifically, most device tree overlays defined in `raspberry-pi/4/...` fail to apply. Luckily, most things should just work in the kernel itself
- Bluetooth works. I successfully connected to a bluetooth speaker and had audio work on it.
- Audio (jack) works. Audio plays through the jack.
- HDMI0 does not show anything beyond stage 2 boot, though HDMI1 works. This appears to be <https://github.com/NixOS/nixpkgs/issues/179701>
  - Setting the suggested `hdmi_force_hotplug = 1` in `config.txt` made no real difference here.
- The maximum screen resolution for my screen is 1368x768x60hz. I suspect that this is because graphics are not officially supported on 5.15 yet. See [this article](https://hackmd.io/@starnight/Enable_graphics_acceleration_on_Raspberry_Pi_4B) for someone getting the `V3D GPU` driver to work on precisely this kernel.

Here is a (reduced) version of the config that works for me:
```nix
{ config, pkgs, lib, ... }:
{
  hardware = {
    bluetooth.enable = true;
    enableRedistributableFirmware = true;
    pulseaudio.enable = true;
    deviceTree.filter = "bcm2711-rpi-*.dtb";
  };

  boot = {
    # Bluetooth doesn't work with rpi4 kernel
    # https://github.com/NixOS/nixpkgs/issues/123725
    kernelPackages = pkgs.linuxPackages;
    # Not sure how much of this this is relevant
    initrd.availableKernelModules = [
      "usbhid"
      "usb_storage"
      "vc4"
      "pcie_brcmstb"      # required for the pcie bus to work
      "reset-raspberrypi" # required for vl805 firmware to load
    ];
    loader = {
      generic-extlinux-compatible.enable = true;
    };
  };

  fileSystems = {
    "/" = {
      device = "/dev/disk/by-label/NIXOS_SD";
      fsType = "ext4";
      options = [ "noatime" ];
    };
  };
}
```
Some elements taken from `nixos-hardware`. I copied those over manually because I load that repo in through a flake, which doesn't make for a nice snippet.

## Upstream kernel 6.0.9

This kernel can be used by setting `boot.kernelPackages = pkgs.linuxPackages_latest;` (or `pkgs.linuxPackages_6_0` to be precise). This kernel failed to boot to desktop, as the x-server started to SEGFAULT on boot.

Edit 28-11: interestingly, [this article](https://melissawen.github.io/blog/2022/11/10/V3D-in-the-mainline) states that video driver support was merged for kernel version 6, but implies there are some bugs. That may explain the SEGFAULTs I'm seeing. I haven't looked further into this.

---

Kernels between 5.15 and 6.0.9 have dropped upstream support, and have been removed from nixpkgs. Therefore I haven't tried them.

Edit: I've added a link to this issue in the Wiki page: https://nixos.wiki/wiki/NixOS_on_ARM/Raspberry_Pi_4
