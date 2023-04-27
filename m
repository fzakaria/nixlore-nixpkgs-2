From: "spietras" <spietras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to use custom filesystems inside a virtual machine with bootloader?
Date: Thu, 27 Apr 2023 18:04:38 +0000
Message-ID: <228572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228572
X-GitHub-Login: spietras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm using a custom filesystem layout (`tmpfs` on root + `ZFS` for persistence, but that doesn't really matter). When installing my configuration on a new machine I use an installer script that creates partitions and filesystems. But before that, I want to test my configuration inside a qemu virtual machine on my development computer. To do that, I followed the tests in #178531 with slight modifications, defined my filesystems, set `useDefaultFilesystems` to `false` and added commands in `postDeviceCommands` that basically mimic what the installer script is doing with setting up partitions and filesystems, except the boot partition.

This approach worked for quite some time. The last commit that it works on is 13ea5dc163f5abde5ed5954b75179eee7c420a8e. If you use the configuration I provided below, the system boots correctly and you can run `lsblk -o NAME,FSTYPE,PARTLABEL,LABEL,SIZE,MOUNTPOINTS` to get something similar to:

```
NAME    FSTYPE  PARTLABEL           LABEL   SIZE    MOUNTPOINTS
vda                                         1G                 
└─vda1  ext4    root                root    1022M   /          
vdb                                         120M               
├─vdb1          BIOSBootPartition           1007K              
└─vdb2  vfat    EFISystem           BOOT    119M    /boot      
```

I don't really know the internals of what's happening, but it seems that there are two disks available in this situation with the boot partition being on the second disk. This is not the same situation as my target configuration, because I have only one disk and the boot partition is on the same disk as other partitions, but it allows you to test almost everything.

Now with the newest commit things don't work anymore. I get an error saying:

```
error: EFI variables can be used only with a partition table of type: hybrid, efi or legacy+gpt.
```

I investigated a little bit, and the commit that introduces the change that outputs the error is 76c7b656bfa9b20a4172f7901285560db4c2c695 by @RaitoBezarius. It seems that the whole virtual machine image-building workflow got an overhaul and my approach doesn't work anymore.

I feel that it's not a bug in the internal logic, but that my approach was wrong. Can someone point me in the right direction of what should I do to be able to use my custom filesystems inside a virtual machine with a bootloader?

## Steps to reproduce

This is a minimal reproducible example. Create `flake.nix`:

```nix
{
  inputs.nixpkgs = {
    type = "github";
    owner = "NixOS";
    repo = "nixpkgs";
    rev = "5e9303c061a896530037496222950feb7284d54d";
    # it works with the commit below
    #rev = "13ea5dc163f5abde5ed5954b75179eee7c420a8e";
  };

  outputs = inputs: {
    nixosConfigurations = {
      foo = let
        system = "x86_64-linux";
        pkgs = import inputs.nixpkgs {inherit system;};
      in
        inputs.nixpkgs.lib.nixosSystem {
          system = system;
          modules = [
            {
              boot.loader.systemd-boot.enable = true;
              system.stateVersion = "23.05";
              users.users.root.password = "";

              virtualisation.vmVariantWithBootLoader = {
                boot.initrd.postDeviceCommands = ''
                  ${pkgs.parted}/bin/parted --script /dev/vda -- mklabel gpt mkpart root 0% 100%
                  ${pkgs.e2fsprogs}/bin/mkfs.ext4 -L root /dev/disk/by-partlabel/root
                '';

                virtualisation = {
                  fileSystems."/" = {
                    device = "/dev/disk/by-label/root";
                    fsType = "ext4";
                    neededForBoot = true;
                  };

                  useDefaultFilesystems = false;
                  useEFIBoot = true;
                };
              };
            }
          ];
        };
    };
  };
}
```

and run:

```sh
nix --extra-experimental-features 'nix-command flakes' run .#nixosConfigurations.foo.config.system.build.vmWithBootLoader
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/228572
