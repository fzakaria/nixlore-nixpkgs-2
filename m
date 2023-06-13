From: "byrongibson" <byrongibson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [SOLVED] mirroredBoots with / on tmpfs build error: Failed to get blkid info (returned 512) for / on tmpfs at /nix/store/<hash>-install-grub.pl line 202
Date: Tue, 13 Jun 2023 21:43:41 +0000
Message-ID: <130125.c1590063077@nixpkgs.nixlore.dev>
In-Reply-To: <130125@nixpkgs.nixlore.dev>
References: <130125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130125#issuecomment-1590063077
X-GitHub-Login: byrongibson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This might have to do with the fact that you are specifying both `boot.grub.device` and `boot.grub.mirroredBoots.*.devices`. Remove the former.
> 
> Here is an excerpt from a nice well-behaved config I used just yesterday:
> 
> ```
>   boot = {
>     loader.grub.enable = true;
>     loader.grub.mirroredBoots = [{
>       path = "/nix/boot";
>       devices = [ "/dev/vda" ];
>     }];
>   };
> ```

Thanks for the example, but a question - how does mirroredBoots work with only one boot device specified?  For comprison, my mirroredBoots section is:

````
boot = {
  kernelPackages = config.boot.zfs.package.latestCompatibleLinuxPackages;
  supportedFilesystems = [ "vfat" "zfs" ];
  zfs.requestEncryptionCredentials = true;
  initrd = {
    network.ssh.enable = true;
    supportedFilesystems = [ "vfat" "zfs" ];
  };
  loader = {
      #systemd-boot.enable = true;  # redundant with grub bootloader, disallowed in 22.05
      efi = {
        canTouchEfiVariables = true;  # required for mirroredBoots;  must be disabled if efiInstallAsRemovable=true
        efiSysMountPoint = "/boot1";  # /boot is default for single-drive boot config, /boot1 or /boot2 for mirrored boots
      };
      grub = {
        version = 2;
        enable = true;
        device = "nodev";   # "/dev/sdx", or "nodev" for efi only
        efiSupport = true;
        #efiInstallAsRemovable = true;  # grub will use efibootmgr; mutually exclusive with canTouchEfiVariables
        zfsSupport = true;
        copyKernels = true;  # for ZFS
        mirroredBoots = [
          {
            devices = [ "nodev" ];
            path = "/boot1";
          }
          {
            devices = [ "nodev" ];
            path = "/boot2";
          }
        ];
      };
    };
  };
````
