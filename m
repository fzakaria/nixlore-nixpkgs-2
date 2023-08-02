From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to resume from hibernate with systemd initrd using btrfs
Date: Wed, 02 Aug 2023 04:53:52 +0000
Message-ID: <213122.c1661493821@nixpkgs.nixlore.dev>
In-Reply-To: <213122@nixpkgs.nixlore.dev>
References: <213122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213122#issuecomment-1661493821
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also note that the issue was with systemd initrd not systemd-boot.

Apologies I meant the former.

I can reproduce this issue pretty reliably, if you could point me towards some docs on how to run the `hibernate` test you linked above I'm happy to have a try.

Below is a snippet of my config, debug notes and all. I had `/nix` mounting with zfsutil but removed it as part of debugging, this necessitated `legacymountpoint` which solved the boot issue but made no difference to the hibernate functionality.

Without systemd initrd resume works fine.

Also note, I expected that the `zfs.forceImportRoot = false` flag would have prevented fresh booting but it doesn't.

```nix
  fileSystems = {
    "/boot" = {
      device = "/dev/disk/by-uuid/DEAD-BEEF";
      fsType = "vfat";
    };    
    "/" = {
      device = "none";
      fsType = "tmpfs";
      options = [ "defaults" "size=8G" "mode=755" ];
    };

    "/nix" = {
      device = "tank/nix";
      fsType = "zfs";
      #options = [ "zfsutil" ];
    };
};


  boot = {
    lanzaboote = {
      enable = true;
      pkiBundle = "/persist/secureboot";
      configurationLimit = 50;
    };
    supportedFilesystems = [ "zfs" ]; # dubious
    loader = {
      timeout = 1;
      efi.canTouchEfiVariables = true;
      systemd-boot.enable = lib.mkForce false;
      #      systemd-boot = {
      #        enable = true;
      #        memtest86.enable = true;
      #        configurationLimit = 20;
      #      };
    };
    initrd = {
      systemd = {
        enable = true;
        emergencyAccess = true; # remove me! TODO
      };
      kernelModules = [ "zfs" ]; # dubious
      availableKernelModules = [
        "xhci_pci"
        "thunderbolt"
        "nvme"
        "usb_storage"
        "sd_mod"
        "tpm_tis"
        "aesni_intel"
        "zfs" # dubious
      ];
      luks.devices = {
        lvm = {
          device = "/dev/disk/by-uuid/foobar";
          allowDiscards = true;
        };
      };
    };
    kernelModules = [ "kvm-intel" ];
    kernelPackages = pkgs.zfs.latestCompatibleLinuxPackages;
    kernelParams = [ "tpm_tis.interrupts=0" ]; # not needed after 6.4.4
    zfs = {
      forceImportRoot = false;
      allowHibernation = true;
    };
    blacklistedKernelModules = [ "hid_sensor_hub" ]; # framework bug
  };

```

I don't think the GPT/LVM layout matters much but here you go just in case.
```
nvme0n1        259:0    0 931.5G  0 disk  
├─nvme0n1p1    259:1    0   512M  0 part  /boot
└─nvme0n1p2    259:2    0   931G  0 part  
  └─lvm        254:0    0   931G  0 crypt 
    ├─vol-swap 254:1    0    32G  0 lvm   [SWAP]
    └─vol-zfs  254:2    0   899G  0 lvm   
```
