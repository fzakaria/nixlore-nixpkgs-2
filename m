From: "nmtake" <nmtake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: parted commands in the NixOS manual assigns same PARTLABEL "primary" to multiple GPT partitions
Date: Sat, 26 Feb 2022 01:42:23 +0000
Message-ID: <161903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161903
X-GitHub-Login: nmtake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`parted` commands in [the NixOS manual](https://github.com/NixOS/nixpkgs/blob/e40bc2494096f0b358fd2142de976164f4068ad6/nixos/doc/manual/installation/installing.chapter.md#installation-summary-sec-installation-summary) assigns same PARTLABEL "primary" to multiple GPT partitions. For example, following the manual would produce

```
$ sudo blkid /dev/loop0p{1,2,3}
/dev/loop0p1: PARTLABEL="primary" PARTUUID="576f450e-9f3a-429f-87bc-c9fb6fb508bd"
/dev/loop0p2: PARTLABEL="primary" PARTUUID="ba5a2c4e-0adf-4111-924e-5eeb07e89ed6"
/dev/loop0p3: PARTLABEL="ESP" PARTUUID="12f85517-dc51-4152-a1de-c582e8b87a81"
```

### Steps To Reproduce

The manual uses following parted commands for GPT partitioning (copy-pasted from the page):

```
# parted /dev/sda -- mklabel gpt
# parted /dev/sda -- mkpart primary 512MiB -8GiB
# parted /dev/sda -- mkpart primary linux-swap -8GiB 100%
# parted /dev/sda -- mkpart ESP fat32 1MiB 512MiB
# parted /dev/sda -- set 3 esp on
```

So I ran the following commands against a loop device:

```
$ dd if=/dev/zero of=file.img bs=1MiB count=10000
$ sudo losetup /dev/loop0 file.img

$ sudo parted /dev/loop0 -- mklabel gpt
$ sudo parted /dev/loop0 -- mkpart primary 512MiB -8GiB
$ sudo parted /dev/loop0 -- mkpart primary linux-swap -8GiB 100%
$ sudo parted /dev/loop0 -- mkpart ESP fat32 1MiB 512MiB
```

Now the loop device looks like:

```
$ sudo blkid /dev/loop0p{1,2,3}
/dev/loop0p1: PARTLABEL="primary" PARTUUID="576f450e-9f3a-429f-87bc-c9fb6fb508bd"
/dev/loop0p2: PARTLABEL="primary" PARTUUID="ba5a2c4e-0adf-4111-924e-5eeb07e89ed6"
/dev/loop0p3: PARTLABEL="ESP" PARTUUID="12f85517-dc51-4152-a1de-c582e8b87a81"
```

### Expected behavior

Assign unique and meaningful `PARTLABEL`s  to the paritions.

### Additional context

[Arch Wiki](https://wiki.archlinux.org/title/Parted#Partition_schemes) says:

> Note: Many tutorials on the web use commands which start with mkpart
> primary even for GPT. They are wrong, this would set "primary" as the partition label.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/161903
