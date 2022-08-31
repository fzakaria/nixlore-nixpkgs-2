From: "pschyska" <pschyska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS on Raspberry Pi 4 Model B | bluetoothctl issue: No default controller available
Date: Wed, 31 Aug 2022 10:03:17 +0000
Message-ID: <123725.c1232733323@nixpkgs.nixlore.dev>
In-Reply-To: <123725@nixpkgs.nixlore.dev>
References: <123725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123725#issuecomment-1232733323
X-GitHub-Login: pschyska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Majiir I recently worked on my system again, and was able to use bluetooth with upstream kernels 5.15.63 (linuxPackages @ nixos-unstable) and 5.19.4 (linuxPackages_latest). I didn't do anything special. I'm not importing nixos-hardware.

config.txt:
```config.txt
arm_64bit=1
enable_uart=1
uart_2ndstage=1
enable_gic=1
armstub=RPI_EFI.fd
disable_commandline_tags=1
disable_overscan=1
device_tree_address=0x1f0000
device_tree_end=0x200000
dtoverlay=miniuart-bt
#dtoverlay=upstream-pi4
```
(upstream-pi4 always crashed the system during boot)
EEPROM is https://github.com/raspberrypi/rpi-eeprom/blob/master/firmware/stable/pieeprom-2022-08-02.bin 
RPI_EFI and the boot code is from https://github.com/pftf/RPi4/releases/tag/v1.33.
I have a 4 B rev 1.1 with 4G RAM and removed the 3G limit in UEFI and set the boot mode to ACPI+DeviceTree (with just ACPI I'm missing a lot of functionality like raspberrypi_cpufreq).

relevant nix config:
```nix
{pkgs, ...}: {
  boot = {
    loader = {
      timeout = 3;

      # requires uefi firmware!
      systemd-boot = {
        enable = true;
        consoleMode = "max";
      };
      efi.canTouchEfiVariables = true;
      generic-extlinux-compatible.enable = false;
    };
    kernelPackages = pkgs.linuxPackages_latest; # or without _latest
    # kernelParams not set, defaults to = ["loglevel=4"];

    initrd.availableKernelModules = [ "pcie-brcmstb" "reset-raspberrypi" ]; # USB hid in initrd to unlock luks devices
  };

  hardware.enableRedistributableFirmware = true;
  hardware.deviceTree.filter = "bcm2711-rpi-4-b.dtb";
  systemd.services."getty@".enable = false;
  powerManagement.cpuFreqGovernor = "schedutil";
}
```

Bear in mind that depending on you UART settings, the bluetooth device is either /dev/ttyAMA0, or one of the /dev/ttyS* (IIRC it was /dev/ttyS1 for me with miniuart-bt, but for most it's /dev/ttyS0, IDK why it moved to the 1 for me ¯\\_(ツ)_/¯). In either case, make sure you don't put a linux console onto this device (e.g. with the referenced kernel params, or via enabling getty@tty* or similar). If you use mini UART, you have to update `btattach -B /dev/ttyS0 -P bcm -S 3000000` accordingly. Afterwards I `systemctl restart bluetooth` and could the the controller in bluetoothctl, and could `power on` and `scan on` and got results.

I can't give you the full config, is split up into many modules within my system flake, but I can query specific config values in repl for you if you want to know more.
