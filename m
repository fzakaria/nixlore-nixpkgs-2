From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ZFS autoexpand doesn't work
Date: Sat, 12 Dec 2020 14:15:10 +0000
Message-ID: <106745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106745
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
ZFS pools with autoexpand enabled don't autoexpand. Here is a relevant openzfs commit that might be interesting: https://github.com/openzfs/zfs/commit/d441e85dd754ecc15659322b4d36796cbd3838de

**To Reproduce**
Steps to reproduce the behavior:

1. Create a partition on a test device smaller than the physical size.
2. Create a zpool with autoexpand=on
3. Resize the partition
4.Observe the zpool does not grow

**Expected behavior**

With autoexpand=on, the pool should grow if the underlying device or partition grows.

**Log**

```
[nix-shell:~]$ sudo gdisk /dev/mmcblk0
GPT fdisk (gdisk) version 1.0.5

Partition table scan:
  MBR: protective
  BSD: not present
  APM: not present
  GPT: present

Found valid GPT with protective MBR; using GPT.

Command (? for help): p
Disk /dev/mmcblk0: 62333952 sectors, 29.7 GiB
Sector size (logical/physical): 512/512 bytes
Disk identifier (GUID): 2A3EAEA5-2A9B-4E9C-B24A-7AF671C69ABB
Partition table holds up to 128 entries
Main partition table begins at sector 2 and ends at sector 33
First usable sector is 34, last usable sector is 62333918
Partitions will be aligned on 2048-sector boundaries
Total free space is 62333885 sectors (29.7 GiB)

Number  Start (sector)    End (sector)  Size       Code  Name

Command (? for help): n
Partition number (1-128, default 1):
First sector (34-62333918, default = 2048) or {+-}size{KMGTP}:
Last sector (2048-62333918, default = 62333918) or {+-}size{KMGTP}: +1G
Current type is 8300 (Linux filesystem)
Hex code or GUID (L to show codes, Enter = 8300):
Changed type of partition to 'Linux filesystem'

Command (? for help): p
Disk /dev/mmcblk0: 62333952 sectors, 29.7 GiB
Sector size (logical/physical): 512/512 bytes
Disk identifier (GUID): 2A3EAEA5-2A9B-4E9C-B24A-7AF671C69ABB
Partition table holds up to 128 entries
Main partition table begins at sector 2 and ends at sector 33
First usable sector is 34, last usable sector is 62333918
Partitions will be aligned on 2048-sector boundaries
Total free space is 60236733 sectors (28.7 GiB)

Number  Start (sector)    End (sector)  Size       Code  Name
   1            2048         2099199   1024.0 MiB  8300  Linux filesystem

Command (? for help): w

Final checks complete. About to write GPT data. THIS WILL OVERWRITE EXISTING
PARTITIONS!!

Do you want to proceed? (Y/N): y
OK; writing new GUID partition table (GPT) to /dev/mmcblk0.
The operation has completed successfully.

[nix-shell:~]$ sudo zpool create -o autoexpand=on foo /dev/mmcblk0p1

[nix-shell:~]$ zpool list -v
NAME                                                    SIZE  ALLOC   FREE  CKPOINT  EXPANDSZ   FRAG    CAP  DEDUP    HEALTH  ALTROOT
foo                                                     960M   116K   960M        -         -     0%     0%  1.00x    ONLINE  -
  mmcblk0p1                                             960M   116K   960M        -         -     0%  0.01%      -  ONLINE

[nix-shell:~]$ sudo growpart /dev/mmcblk0 1
CHANGED: partition=1 start=2048 old: size=2097152 end=2099200 new: size=62331871 end=62333919

[nix-shell:~]$ zpool list -v
NAME                                                    SIZE  ALLOC   FREE  CKPOINT  EXPANDSZ   FRAG    CAP  DEDUP    HEALTH  ALTROOT
foo                                                     960M   116K   960M        -         -     0%     0%  1.00x    ONLINE  -
  mmcblk0p1                                             960M   116K   960M        -         -     0%  0.01%      -  ONLINE


[nix-shell:~]$ sudo zpool online -e foo /dev/mmcblk0p1

[nix-shell:~]$ zpool list -v
NAME                                                    SIZE  ALLOC   FREE  CKPOINT  EXPANDSZ   FRAG    CAP  DEDUP    HEALTH  ALTROOT
foo                                                    29.7G   150K  29.7G        -         -     0%     0%  1.00x    ONLINE  -
  mmcblk0p1                                            29.7G   150K  29.7G        -         -     0%  0.00%      -  ONLINE

```

udev: https://gist.github.com/grahamc/9d50504ea664ef6cda17ef05f9b5eae0

zed just said:

```
Dec 12 09:06:52 Petunia zed[24105]: eid=3281 class=history_event pool_guid=0x930024EC875F4787
```

**Additional context**

I've replicated this with AWS EBS Volumes where the entire disk is dedicated to the pool, too.

**Notify maintainers**

cc @Mic92 @hmenke @jcumming @jonringer @wizeman @fpletz @globin

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
[grahamc@Petunia:~]$ zfs --version
zfs-0.8.4-1
zfs-kmod-0.8.4-1


 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.18, NixOS, 20.09.1889.58f9c4c7d3a (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201102_550e11f`
 - channels(root): `"flox, nixos-20.09.2016.19db3e5ea27, nixos_stage-20.09beta913.81217f0f69a"`
 - channels(grahamc): `"flox"`
 - nixpkgs: `/etc/nixpkgs`

```

and I've also seen this on unstable with zfs 2.0.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106745
