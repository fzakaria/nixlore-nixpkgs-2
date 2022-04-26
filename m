From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Btrfs not compressing nix/store where zfs does
Date: Tue, 26 Apr 2022 02:01:54 +0000
Message-ID: <170347.c1109218540@nixpkgs.nixlore.dev>
In-Reply-To: <170347@nixpkgs.nixlore.dev>
References: <170347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170347#issuecomment-1109218540
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://wiki.archlinux.org/title/Btrfs#Displaying_used.2Ffree_space

> General linux userspace tools such as [df(1)](https://man.archlinux.org/man/df.1) will inaccurately report free space on a Btrfs partition.

> The same limitations apply to tools which analyze space usage for some subset of the filesystem, such as [du(1)](https://man.archlinux.org/man/du.1) or [ncdu(1)](https://man.archlinux.org/man/ncdu.1), as they do not take into account reflinks, snapshots and compression. Instead, see [btdu](https://aur.archlinux.org/packages/btdu/)AUR and [compsize](https://wiki.archlinux.org/title/Btrfs#View_compression_types_and_ratios) for btrfs-aware alternatives.

For me, `du` shows /nix/store 12G, while `compsize` shows 4G:
```
$ sudo du -xsh /nix/store
12G	/nix/store

$ sudo compsize /nix/store  
Processed 615600 files, 166694 regular extents (437121 refs), 404030 inline.
Type       Perc     Disk Usage   Uncompressed Referenced  
TOTAL       40%      4.0G         9.9G          21G       
none       100%      894M         894M         1.4G       
zstd        34%      3.1G         9.0G          20G
```

And you don't need to edit hardware-configuration.nix, if your hardware-configuration.nix contains something like:
```
  fileSystems."/" =
    { device = "/dev/disk/by-uuid/xxx";
      fsType = "btrfs";
    };
```

Edit configuration.nix, add:
```
fileSystems."/".options = [ "compress-force=zstd" ];
```
instead, the configs will be merged.
