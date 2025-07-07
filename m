From: "CyberT3C" <CyberT3C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Mon, 07 Jul 2025 22:55:38 +0000
Message-ID: <225743.c3046731443@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-3046731443
X-GitHub-Login: CyberT3C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Reporting success Dell XPS 9315
- everything works as expected

EDIT: I forgot about the second camera for face recognition that is still not working but since now i've not even tried to make it happen

Cam works in Firefox, Brave, Gnome Cam and cheese. Cam with Pipewire works like a charm. We should get this into the wiki because it took me over a year to have a working solution for my webcam.
```bash
[developer@nixos-laptop:~]$ cat /sys/class/dmi/id/product_name 
XPS 9315

[developer@nixos-laptop:~]$ nixos-version 
25.11pre824861.5c724ed1388e (Xantusia)

[developer@nixos-laptop:~]$ uname -r
6.15.4
```
What stuck in my head after this debug journey:

## OVTI01A0 in general
- v4l2loopback cannot communicate with this sensor, too old
- icamerascr which is included in alot ip6 packages is also not able to communicate with it
- libcamerasrc works
- If you want to use the device directly by /dev/videoXY make sure you have a discover logic bevor because the device will always end up with a different number in the end. Depends on boot timing.

edit:
# OVTI01AB IR cam 400p
Missing driver, No driver for this sensor in the linux kernel
Nothing to find online about it. I thought this Notebook also ships with ubuntu preinstalled.
How do dell install the driver?
``` sh
ls -la /sys/bus/i2c/devices/i2c-OVTI01AB\:00/
total 0
drwxr-xr-x 4 root root    0 Jul  8 11:58 .
drwxr-xr-x 4 root root    0 Jul  8 11:07 ..
lrwxrwxrwx 1 root root    0 Jul  8 11:58 firmware_node -> ../../../../../../../../LNXSYSTM:00/LNXSYBUS:00/PNP0A08:00/OVTI01AB:00
-r--r--r-- 1 root root 4096 Jul  8 11:58 modalias
-r--r--r-- 1 root root 4096 Jul  8 11:58 name
drwxr-xr-x 2 root root    0 Jul  8 11:07 physical_location
drwxr-xr-x 2 root root    0 Jul  8 11:07 power
lrwxrwxrwx 1 root root    0 Jul  8 11:58 subsystem -> ../../../../../../../../../bus/i2c
-rw-r--r-- 1 root root 4096 Jul  8 11:58 uevent
-r--r--r-- 1 root root 4096 Jul  8 11:58 waiting_for_supplier
```
waiting_for_supplier -> indicates missing dependencies
-> time to investigate

## nixos
1) The most important step is to patch the linux kernel if your are < 6.16. This will fix the missing GPIO Pin 0x02.
2) Don't use any nixos ipu6 specified camera packages. These will mess up everything. Libcamera works for OVTI01A0!
3) Pipewire works like a charm for me. But in the file is also a service for v4l2 fallback if you need it in any case but then pipewire won't work anymore.

Unfurtunately there is no documentation in the nixos wiki for pipewire and the camera but the correct plugin for libcamera is already included in the nixos package. All you need is to activate it.

Webbrowser support: Last but not least enable pipewire in your favorit browser and don't forget about XDG.

## Improve Hardware Support – IPU6 Package
I'm trying to better understand how camera support is handled in the IPU6 package. Could someone clarify how it’s intended to work?

From my experience, including a non-functional sensor and then blocking traffic for other processes via v4l2 feels like an unfortunate side effect. As a new NixOS user, it took me quite some time to realize that these packages were interfering with my entire setup — and making debugging significantly harder.

While this is the recommended approach in the documentation, I would strongly suggest either excluding webcam functionality from the IPU6 packages by default or refactoring it to provide more flexibility — e.g., offering a choice between legacy v4l2 and pipewire, and adding clearer log output or warnings for unsupported devices.

@immae I saw you have the same device.

## TLDR: Use the nixos unstable channel with Linux Kerne 6.15.4 and import my config.
``` nix
# files you need
# https://github.com/CyberT3C/nixos-config/blob/main/dell-xps-9315-cam.nix
# https://github.com/CyberT3C/nixos-config/blob/main/dell-xps-9315-mic.nix
# https://github.com/CyberT3C/nixos-config/blob/main/kernel-patch-int3472.nix
# https://github.com/CyberT3C/nixos-config/blob/main/intel-int3472-gpio-type.patch
{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      <nixos-hardware/dell/xps/13-9315>
      ./dell-xps-9315-mic.nix
      ./dell-xps-9315-cam.nix
    ];

  boot.kernelPackages = pkgs.linuxPackages_6_15;
