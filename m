From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/modules/installer/sd-card/sd-image-mips64el.nix: init
Date: Wed, 02 Aug 2023 04:49:10 +0000
Message-ID: <194153.c1661490771@nixpkgs.nixlore.dev>
In-Reply-To: <194153@nixpkgs.nixlore.dev>
References: <194153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194153#issuecomment-1661490771
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The full installer builds from `x86_64-linux` at ed45b4a9965c13459e92c014abd3da33329f14fe:

```
$ git rev-parse HEAD
ed45b4a9965c13459e92c014abd3da33329f14fe

$ nix-instantiate \
  nixos \
  -A config.system.build.sdImage \
  --arg configuration '{config,lib,pkgs,...}@args: (import ./nixos/modules/installer/sd-card/sd-image-mips64el.nix args) // { nixpkgs.hostPlatform = lib.systems.examples.octeon; nixpkgs.buildPlatform = builtins.currentSystem; }' --keep-going --show-trace

trace: warning: system.stateVersion is not set, defaulting to 23.11. Read why this matters on https://nixos.org/manual/nixos/stable/options.html#opt-system.stateVersion.
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/90gvixdily6k0hvk47fzhcrc5439lhn5-nixos-sd-image-23.11pre-git-mips64el-linux.img-mips64el-unknown-linux-gnuabi64.drv

$ nix-build /nix/store/90gvixdily6k0hvk47fzhcrc5439lhn5-nixos-sd-image-23.11pre-git-mips64el-linux.img-mips64el-unknown-linux-gnuabi64.drv
...
Preparing store paths for image...
Creating an EXT4 image of 2512502784 bytes (numInodes=60520, numDataBlocks=492364)
mke2fs 1.47.0 (5-Feb-2023)
Discarding device blocks: done
Creating filesystem with 613404 4k blocks and 153520 inodes
Filesystem UUID: 44444444-4444-4444-8888-888888888888
Superblock backups stored on blocks:
        32768, 98304, 163840, 229376, 294912

Allocating group tables: done
Writing inode tables: done
Creating journal (16384 blocks): done
Copying files into the device: done
Writing superblocks and filesystem accounting information: done

e2fsck 1.47.0 (5-Feb-2023)
Pass 1: Checking inodes, blocks, and sizes
Pass 2: Checking directory structure
Pass 3: Checking directory connectivity
Pass 4: Checking reference counts
Pass 5: Checking group summary information
NIXOS_SD: 60038/153520 files (0.1% non-contiguous), 494819/613404 blocks
resize2fs 1.47.0 (5-Feb-2023)
The filesystem is already 613404 (4k) blocks long.  Nothing to do!

dumpe2fs 1.47.0 (5-Feb-2023)
resize2fs 1.47.0 (5-Feb-2023)
Resizing the filesystem on temp.img to 617500 (4k) blocks.
The filesystem on temp.img is now 617500 (4k) blocks long.

Compressing image
*** Zstandard CLI (64-bit) v1.5.5, by Yann Collet ***
./temp.img           : 36.58%   (  2.36 GiB =>    882 MiB, /nix/store/3rgrmmr28fl9r1j4mpd4k4jp0cb4adj0-ext4-fs.img.zst-mips64el-unknown-linux-gnuabi64)
Decompressing rootfs image
/nix/store/3rgrmmr28fl9r1j4mpd4k4jp0cb4adj0-ext4-fs.img.zst-mips64el-unknown-linux-gnuabi64: 2529280000 bytes
Checking that no-one is using this disk right now ... OK

Disk /nix/store/zly6i97rzgvj9jirhwkwwy8zvqp2pxqn-nixos-sd-image-23.11pre-git-mips64el-linux.img-mips64el-unknown-linux-gnuabi64/sd-image/nixos-sd-image-23.11pre-git-mips64el-linux.img: 2.39 GiB, 2569125888 bytes, 5017824 sectors
Units: sectors of 1 * 512 = 512 bytes
Sector size (logical/physical): 512 bytes / 512 bytes
I/O size (minimum/optimal): 512 bytes / 512 bytes

>>> Script header accepted.
>>> Script header accepted.
>>> Created a new DOS (MBR) disklabel with disk identifier 0x2178694e.
/nix/store/zly6i97rzgvj9jirhwkwwy8zvqp2pxqn-nixos-sd-image-23.11pre-git-mips64el-linux.img-mips64el-unknown-linux-gnuabi64/sd-image/nixos-sd-image-23.11pre-git-mips64el-linux.img1: Created a new partition 1 of type 'W95 FAT32' and of size 30 MiB.
/nix/store/zly6i97rzgvj9jirhwkwwy8zvqp2pxqn-nixos-sd-image-23.11pre-git-mips64el-linux.img-mips64el-unknown-linux-gnuabi64/sd-image/nixos-sd-image-23.11pre-git-mips64el-linux.img2: Created a new partition 2 of type 'Linux' and of size 2.4 GiB.
/nix/store/zly6i97rzgvj9jirhwkwwy8zvqp2pxqn-nixos-sd-image-23.11pre-git-mips64el-linux.img-mips64el-unknown-linux-gnuabi64/sd-image/nixos-sd-image-23.11pre-git-mips64el-linux.img3: Done.

New situation:
Disklabel type: dos
Disk identifier: 0x2178694e

Device                                                                                                                                                                              Boot Start     End Sectors  Size Id Type
/nix/store/zly6i97rzgvj9jirhwkwwy8zvqp2pxqn-nixos-sd-image-23.11pre-git-mips64el-linux.img-mips64el-unknown-linux-gnuabi64/sd-image/nixos-sd-image-23.11pre-git-mips64el-linux.img1      16384   77823   61440   30M  b W95
/nix/store/zly6i97rzgvj9jirhwkwwy8zvqp2pxqn-nixos-sd-image-23.11pre-git-mips64el-linux.img-mips64el-unknown-linux-gnuabi64/sd-image/nixos-sd-image-23.11pre-git-mips64el-linux.img2 *    77824 5017823 4940000  2.4G 83 Linu

The partition table has been altered.
Syncing disks.

4940000+0 records in
4940000+0 records out
2529280000 bytes (2.5 GB, 2.4 GiB) copied, 13.6199 s, 186 MB/s
mkfs.fat 4.2 (2021-01-31)
fsck.fat 4.2 (2021-01-31)
Checking we can access the last sector of the filesystem
Boot sector contents:
System ID "mkfs.fat"
Media byte 0xf8 (hard disk)
       512 bytes per logical sector
      2048 bytes per cluster
         4 reserved sectors
First FAT starts at byte 2048 (sector 4)
         2 FATs, 16 bit entries
     30720 bytes per FAT (= 60 sectors)
Root directory starts at byte 63488 (sector 124)
       512 root directory entries
Data area starts at byte 79872 (sector 156)
     15321 data clusters (31377408 bytes)
32 sectors/track, 4 heads
         0 hidden sectors
     61440 sectors total
Checking for unused clusters.
firmware_part.img: 1 files, 0/15321 clusters
61440+0 records in
61440+0 records out
31457280 bytes (31 MB, 30 MiB) copied, 0.155094 s, 203 MB/s
/nix/store/zly6i97rzgvj9jirhwkwwy8zvqp2pxqn-nixos-sd-image-23.11pre-git-mips64el-linux.img-mips64el-unknown-linux-gnuabi64/sd-image/nixos-sd-image-23.11pre-git-mips64el-linux.img : 36.01%   (  2.39 GiB =>    882 MiB, /nix/store/zly6i97rzgvj9jirhwkwwy8zvqp2pxqn-nixos-sd-image-23.11pre-git-mips64el-linux.img-mips64el-unknown-linux-gnuabi64/sd-image/nixos-sd-image-23.11pre-git-mips64el-linux.img.zst)

/nix/store/zly6i97rzgvj9jirhwkwwy8zvqp2pxqn-nixos-sd-image-23.11pre-git-mips64el-linux.img-mips64el-unknown-linux-gnuabi64
```
