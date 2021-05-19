From: "lonetech" <lonetech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lvm2 blkdeactivate shell script has incorrect hardcoded paths
Date: Wed, 19 May 2021 07:16:19 +0000
Message-ID: <123639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123639
X-GitHub-Login: lonetech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Shell script `blkdeactivate` has hardcoded paths to required tools like `lsblk`, `umount` and `sort`. Those paths (`/bin` in these cases) do not exist on NixOS. 

**To Reproduce**

1. Identify a non-critical drive, e.g. a USB stick. 
2. Run `blkdeactivate /dev/whatever` to unmount and deactivate (from lvm, dm, md, vdo layers) it. 

**Expected behavior**
Device should be unmounted and unmapped, leaving only the block device. It should no longer be mounted or participate in software RAID etc. 

**Screenshots**
```
# blkdeactivate /dev/disk/by-id/usb-IBM-DTLA_-307075_293093F06178-0\:0 
/run/current-system/sw/bin/blkdeactivate: line 47: /bin/umount: No such file or directory
Deactivating block devices:
/run/current-system/sw/bin/blkdeactivate: line 375: /bin/lsblk: No such file or directory
/run/current-system/sw/bin/blkdeactivate: line 375: /bin/sort: No such file or directory
/run/current-system/sw/bin/blkdeactivate: line 436: /bin/lsblk: No such file or directory
/run/current-system/sw/bin/blkdeactivate: line 439: SKIP_DEVICE_LIST: bad array subscript
```

**Additional context**
This script failing could cause problems with e.g. shutdowns on systems with software RAID. 

**Notify maintainers**
@raskin @ajs124 @flokli 

**Metadata**
 - system: `"i686-linux"`
 - host os: `Linux 5.4.100, NixOS, 20.09.3343.8d82c865b41 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
Sorry, my first bug report and I don't know what to fill in here. 
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
 - nixpkgs.lvm2
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123639
