From: "wriver4" <wriver4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos 23.05 builds but won't boot
Date: Fri, 11 Aug 2023 16:34:04 +0000
Message-ID: <248293.c1675066624@nixpkgs.nixlore.dev>
In-Reply-To: <248293@nixpkgs.nixlore.dev>
References: <248293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248293#issuecomment-1675066624
X-GitHub-Login: wriver4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemctl status var-lib-lxcfs.mount
service could not be found
nixos config.nix,saved 
  #Container lxd lxc
  virtualisation.lxd.enable = true;
  virtualisation.lxc.lxcfs.enable = true;
nixos config.nix
current for troubleshooting
  #virtualisation.lxd.enable = true;
  #virtualisation.lxc.lxcfs.enable = true;
hardware.nix
{ config, lib, pkgs, modulesPath, ... }:

{
  imports =
    [ (modulesPath + "/installer/scan/not-detected.nix")
    ];

  boot.initrd.availableKernelModules = [ "xhci_pci" "ehci_pci" "ahci" "sd_mod" "sdhci_pci" ];
  boot.initrd.kernelModules = [ ];
  boot.kernelModules = [ "kvm-intel" ];
  boot.extraModulePackages = [ ];

  fileSystems."/" =
    { device = "/dev/disk/by-uuid/98ac3fba-efe1-4377-9c52-4e9824ce94c2";
      fsType = "ext4";
    };

  fileSystems."/boot" =
    { device = "/dev/disk/by-uuid/7070-4527";
      fsType = "vfat";
    };

  fileSystems."/var/lib/lxcfs" =
    { device = "lxcfs";
      fsType = "fuse.lxcfs";
    };

  fileSystems."/var/lib/lxd/shmounts" =
    { device = "tmpfs";
      fsType = "tmpfs";
    };

  fileSystems."/var/lib/lxd/devlxd" =
    { device = "tmpfs";
      fsType = "tmpfs";
    };

  fileSystems."/var/lib/lxd/storage-pools/default" =
    { device = "/var/lib/lxd/disks/default.img";
      fsType = "btrfs";
      options = [ "loop" ];
    };

  swapDevices = [ ];

   .... skipped networking

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  hardware.cpu.intel.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
}
So, I am guessing if I delete the lxcfs "mount" that may fix the boot issue . I am thinking it would be easier but not as much of a lesson to delete all the lx* stuff and start over. Thoughts?
