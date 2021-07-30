From: "codelamb" <codelamb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graphical ISO image may be lacking mtools
Date: Fri, 30 Jul 2021 19:57:36 +0000
Message-ID: <132094.c890121690@nixpkgs.nixlore.dev>
In-Reply-To: <132094@nixpkgs.nixlore.dev>
References: <132094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132094#issuecomment-890121690
X-GitHub-Login: codelamb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Was it required for `gparted` and rather than using `parted` (no G) you preferred to use `gparted` to setup your partitions? 

I used `parted` for partitioning and `gparted` for diagnostics. 

I used the following commands from the official manual:

```
# parted /dev/sda -- mklabel gpt
# parted /dev/sda -- mkpart primary 512MiB -8GiB
# parted /dev/sda -- mkpart primary linux-swap -8GiB 100%
# parted /dev/sda -- mkpart ESP fat32 1MiB 512MiB
# parted /dev/sda -- set 3 esp on
```

and

```
# mkfs.ext4 -L nixos /dev/sda1
# mkswap -L swap /dev/sda2
# swapon /dev/sda2
# mkfs.fat -F 32 -n boot /dev/sda3        
# mount /dev/disk/by-label/nixos /mnt
# mkdir -p /mnt/boot                      
# mount /dev/disk/by-label/boot /mnt/boot 
# nixos-generate-config --root /mnt
# nano /mnt/etc/nixos/configuration.nix
# nixos-install
# reboot
```

It seems that system was able to format sda3, but was not able to use it. 

Error message i was getting on `nixos-install` is similar to in #NixOS/nix/issues/3198

```
mv: error writing '/nix/store/a3s9xiiwb55p6n0lgqn3jb0g4n309jac-etc-bashrc': No space left on device
mv: error writing '/nix/store/7kmi461sdrgs9dz9a1bsgl95yzyjdn4j-etc-os-release': No space left on device
builder for '/nix/store/kk4c3by66s2w09lq5vrlzqy0mdkdkpq7-etc-bashrc.drv' failed with exit code 1
note: build failure may have been caused by lack of free disk space
```

And `gparted` gave me message:
```
Unable to read the contents of this file system!
Because of this some operations may be unavailable.
The cause might be a missing software package.
The following list of software packages is required for fat32 file system support: dosfstools, mtools.
```

The filesystem `gparted` was unable to read was boot (/dev/sdb3 of laptop's hdd). `Gparted` treated laptop's hdd as /sdb, and bootable usb drive as /sda. After installation of `mtools`, disks switched places, and  hdd became /sda, and usb drive became /sdb, and the rest of installation went smoothly. 

Edit: actually I repeated partitioning - formating - mounting steps several times, before installing mtools. In at least one occasion I tried /dev/sdb in commands instead of /dev/sda with no results. Maybe I had missed or misstyped a command or something. I would not like to repeat the installation to check repeatability.
The first time I noticed that installation iso lacks fat32 filesystem support was when I unsuccessfully tired to backup /home directory to another USB drive  before re-installation. So maybe it is worth to include relevant tools anyways.
