From: "CyberT3C" <CyberT3C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Tue, 08 Jul 2025 06:05:26 +0000
Message-ID: <225743.c3047489839@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-3047489839
X-GitHub-Login: CyberT3C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Failure reports with occurrences of the following error in dmesg could be related to the upstream issue below: `GPIO type 0x12 unknown; the sensor may not work`
> 
> This is the upstream issue: [intel/ipu6-drivers#281](https://github.com/intel/ipu6-drivers/issues/281)
> 
> There are three reports (including my own) with this message. I've just updated to 24.05 beta and the behavior remains the same.
> 
> These are the related reports: [#225743 (comment)](https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2665308258) [#225743 (comment)](https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2742997072) [#225743 (comment)](https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2753566379)

You need to do what I did and Patch the linux kernel modul int3472 or get a new kernel where this is already included.
Search for 
``` int3472/common.h
#define INT3472_GPIO_TYPE_HANDSHAKE				0x12 
```
I had to patch the common.h and discrete.c - I am 99% confident that this is the same for you.

# Debug Info
Maybe you can provide some debug information.
So INT3472 is the driver for intel ACPI.


Please do this:


# first step, check if the driver is loaded
# identify your camera sensor and do:
# example
# /sys/bus/i2c/devices/i2c-OVTI01A*
# my sensor
ls -la /sys/bus/i2c/devices/i2c-OVTI01A0\:00/
# working output
drwxr-xr-x 5 root root    0 Jul  8 11:58 .
drwxr-xr-x 4 root root    0 Jul  8 00:30 ..
lrwxrwxrwx 1 root root    0 Jul  8 11:58 driver -> ../../../../../../../../../bus/i2c/drivers/ov01a10
lrwxrwxrwx 1 root root    0 Jul  8 11:58 firmware_node -> ../../../../../../../../LNXSYSTM:00/LNXSYBUS:00/PNP0A08:00/OVTI01A0:00
-r--r--r-- 1 root root 4096 Jul  8 11:58 modalias
-r--r--r-- 1 root root 4096 Jul  8 11:58 name
drwxr-xr-x 2 root root    0 Jul  8 11:07 physical_location
drwxr-xr-x 2 root root    0 Jul  8 11:07 power
lrwxrwxrwx 1 root root    0 Jul  8 11:58 software_node -> ../../../../../../../../../kernel/software_nodes/OVTI01A0-2
lrwxrwxrwx 1 root root    0 Jul  8 00:30 subsystem -> ../../../../../../../../../bus/i2c
-rw-r--r-- 1 root root 4096 Jul  8 00:30 uevent
drwxr-xr-x 3 root root    0 Jul  8 00:30 video4linux

# If the /driver path is missing you know this is the thing you have to work on
# fix the driver dependcies for your hardware
#  without the driver no media controller will ever be able to communicate with your cam

# some debug output, might be usefull

nix-shell -p acpica-tools gpio-utils

ls /dev/gpiochip*
sudo cat /sys/kernel/debug/gpio

sudo acpidump -b
iasl -d dsdt.dat
grep -R "HID" -n dsdt.dsl | grep -i "INT33"
grep -A 30 "Method.*GINF" dsdt.dsl
grep -A 20 "Method.*PINR" dsdt.dsl

sudo find /sys/devices -name "*ipu*" 2>/dev/null

#search for gpio type
grep -B 10 -A 10 "0x12" dsdt.dsl | grep -A 15 -B 15 -E "(GPIO|GpioIo|PINR)"

# list all devices
grep -n -A 20 "Name.*_HID.*INT3472" dsdt.dsl | grep -A 35 -B 5 "_UID"

# analyse
9.560238] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
INT3472:01


sudo find /sys/bus -name "*int3472*" 2>/dev/null
sudo find /sys/drivers -name "*int3472*" 2>/dev/null

[nix-shell:~/tmp]$ sudo ls -la (dericteros from last commands)

# does this producec any outpu?

sudo dmesg -C

# try to activate camera
# deactivate

# Check debug output
sudo dmesg

I did it it like this:
``` nix
https://github.com/CyberT3C/nixos-config/blob/main/kernel-patch-int3472.nix
https://github.com/CyberT3C/nixos-config/blob/main/kernel-patch-int3472.nix

# apply the patch
  boot.extraModulePackages = [
    (int3472-kernel-module.overrideAttrs (_: {
      patches = [ ./intel-int3472-gpio-type.patch ];
    }))
    config.boot.kernelPackages.v4l2loopback
  ];
```
