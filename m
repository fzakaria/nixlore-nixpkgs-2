From: "jthulhu" <jthulhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adding a step in the installation documentation for Legacy Boot.
Date: Wed, 14 Apr 2021 09:38:10 +0000
Message-ID: <119234.c819382446@nixpkgs.nixlore.dev>
In-Reply-To: <119234@nixpkgs.nixlore.dev>
References: <119234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119234#issuecomment-819382446
X-GitHub-Login: jthulhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hardware-configuration.nix`
```nix
{ config, lib, pkgs, modulesPath, ... }:

{
  imports =
    [ (modulesPath + "/installer/scan/not-detected.nix")
    ];
  boot.initrd.availableKernelModules = [ "ehci_pci" "ahci" "firewire_ohci" "usb_storage" "sd_mod" "sr_mod" "sdhci_pci" ];
  boot.initrd.kernelModules = [ ];
  boot.kernelModules = [ "kvm-intel" ];
  boot.extraModulePackages = [ ];

  fileSystems."/" =
    { device = "/dev/disk/by-uuid/c19759ef-fad4-43d7-bebf-f06e3e6ccda0";
      fsType = "ext4";
    };
 
  swapDevices =
    [ { device = "/dev/disk/by-uuid/593a1db8-a3c2-4439-b6db-7d8c689760aa"; }
    ];

  powerManagement.cpuFreqGovernor = lib.mkDefault "powersave";
}  
```

from `configuration.nix`
```nix
{ config, pkgs, ... }:
{
  boot.loader.grub.enable = true;
  boot.loader.grub.version = 2;
  boot.loader.grub.device = "/dev/sda";
}
```
