From: "0kaz-sec" <0kaz-sec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LVM RAID1 device-mapper pointer error
Date: Sun, 20 Aug 2023 15:41:23 +0000
Message-ID: <250374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250374
X-GitHub-Login: 0kaz-sec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been trying to set-up a RAID1 on two disks that have the same sizes, with the console installer. After partioning each disks into 3 partitions (boot, root, swap) with parted (following the manual) I inputed the following commands to attempt to use LVM as my RAID1 :

```
pvcreate /dev/sda1
pvcreate /dev/sdb1
vgcreate vgraid /dev/sda1 /dev/sb1
lvcreate --type raid1 -m 1 -l 100%FREE -n lvraid vgraid
```

the last command gives me this :

`raid1: Required device-mapper target(s) not detected in your kernel.`

The only answers I could find online for similar problems were to install the package kmod-dm-raid which doesn't seem to be possible.


Results of  `nix-shell -p nix-info --run "nix-info -m"` : 
```
- system: `"x86_64-linux"`
- hosts os: `Linux 6.1.42, NixOS, 23.05 (Stoat), 23.05.2533.9652a97d9738`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.13.3`
- channels(root): `"nixos-23.05.2533.9652a97d9738"`
- nixpksg: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/250374
