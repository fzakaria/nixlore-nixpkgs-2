From: "MarcFontaine" <MarcFontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Using ZFS in combination with suspend to disk may cause filesystem corruption
Date: Sun, 06 Dec 2020 20:20:45 +0000
Message-ID: <106093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106093
X-GitHub-Login: MarcFontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Suspend to disk / hibernation in combination with ZFS may lead to filesystem corruption. 

**To Reproduce**
The problem only shows up occasionally about once on every 30 startups. 
I had been using suspend to disk on my laptop without problem for several years.
After changing from BTRFS to ZFS the import of the ZFS pool  occasionally stalls when resuming from
hibernate. A message says that the pool is corrupted and gets reconstructed.
Once the pool was corrupted  irreparably.

**Root cause**
ZFS does not support filesystem freeze and thaw under Linux at the moment.
(see https://github.com/openzfs/zfs/issues/260)

~~When going into hibernation the pool is not exported/unmounted.~~
~~(The system is not properly shut down at all and this is same situation for all filesystems).~~

The problem is that when resuming from hibernation the initrd tries to import the pool
(it also tries to fix a corrupted pool and effectively modifies the pool/partition).
This happens before checks for a possible resume from hibernation
and before the system returns to the state in which it had been suspended.

~~This means that after returning from suspend to disk
the partition with the zpool is no longer in the state
it was when the system was suspended.~~

~~Suspend to disk is a kind of hack which leaves (or may leave)
the filesystem on the hard disk in an inconsistent state.
Discarding the suspended system state or mounting the file system from an other installation may cause problems.
On the other hand before I had changed to ZFS I did not experience any problems
and this filesystem corruption caught me without warning.~~

**Expected behavior**
It may be possible to fix the problem by reordering the sequence of actions in initrd.
Unless there is a fix for this NixOS should disable the combination of ZFS and hibernation.
(More precisely, initrd should either contain the setup scripts for ZFS or the scripts for
return-from-hibernate). 
At least there should be a warning.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106093
