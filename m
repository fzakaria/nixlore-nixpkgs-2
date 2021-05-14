From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi4: GPIO Access and Hardware Revision Missing
Date: Fri, 14 May 2021 16:50:38 +0000
Message-ID: <122993.c841369191@nixpkgs.nixlore.dev>
In-Reply-To: <122993@nixpkgs.nixlore.dev>
References: <122993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122993#issuecomment-841369191
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, it is running this kernel version. Here is the relevant part of the `configuration.nix`:
```nix
boot = {
    loader = {
      # Use the extlinux bootloader instead of Grub.
      grub.enable = false;
      generic-extlinux-compatible.enable = true;
      
      raspberryPi = {
        enable = true;
        version = 4;
        # Stuff that goes into /boot/config.txt
        firmwareConfig = ''
          iomem=relaxed
          strict-devmem=0
        '';
      };
    };
    
    # Must use a custom raspberry pi 4 kernel for drivers
    kernelPackages = pkgs.linuxPackages_rpi4;

    # Makes the TTYs working
    kernelParams = [
      "8250.nr_uarts=1"
      "console=ttyAMA0,115200"
      "console=tty1"
      "iomem=relaxed"
      "strict-devmem=0"
    ];
  };
```

The `iomem=relaxed` and `strict-devmem=0` lines are taken from the second bug report against pigpio, but I am not sure if they really make it to the configuration. The Debian wiki [also mentions this](https://wiki.debian.org/RaspberryPi4) (section GPIO support), as the default kernel configuration seems to be the cause of at least the mmap error.
