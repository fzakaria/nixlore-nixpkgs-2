From: "akamaus" <akamaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Creating LVM RAID fails due to missing device-mapper target
Date: Thu, 27 Aug 2020 05:58:36 +0000
Message-ID: <96433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96433
X-GitHub-Login: akamaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Besides regular volumes Logical Volume Manager also support software RAID (man 7 lvmraid). Unfortunately, only raid0 works.

**To Reproduce**
Steps to reproduce the behavior:
1. sudo vgcreate vg_test /dev/sda1 /dev/sdb1
2. sudo lvcreate -n tst_raid1 vg_test --mirrors 2
3.  Error `raid1: Required device-mapper target(s) not detected in your kernel.` is displayed

**Expected behavior**
A logical volume mirroring it's contents to two physical volumes should be created.

**Additional context**
Trying to create different raid types results in similar errors. There are some reports saying you should manually load kernel modules required. i tried `modprobe raid0 raid1 raid456`, didn't make a difference.
https://www.suse.com/support/kb/doc/?id=000017819

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
- system: `"x86_64-linux"`
 - host os: `Linux 5.4.35, NixOS, 20.03.git.041aaf644a0 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `""`
 - channels(test): `""`
 - channels(dvyal): `""`
 - nixpkgs: `/home/dvyal/nixpkgs`
```
Built with a couple of innocent commits on top of the official commit ab3adfe1c769

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96433
