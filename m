From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unable to resume from hibernate with systemd initrd using btrfs
Date: Sat, 28 Jan 2023 08:55:41 +0000
Message-ID: <213122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213122
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I have been unable to successfully get resume from hibernation working using the systemd initrd system (`boot.initrd.systemd.enable = true`).

I am using a luks + btrfs + swapfile configuration, but was able to immediately get a successful resume from hibernation once I disabled the systemd init system.

Currently, once entering hibernation (using `systemctl hibernate`) and then trying to resume to the previous state, the device will not attempt to resume from the suspended state but instead boot into a fresh new state.

After disabling the systemd init system, the previous steps result in a successful resume from hibernation.

### Steps To Reproduce
1. boot and login as normal
2. `systemctl hibernate`
3. press power button to start system
4. enter luks decryption passphrase
5. system will then boot a fresh state rather than into the suspended one

### Configuration to reproduce the behavior
```console
[user@system:~]$ lsblk -f
NAME            FSTYPE      FSVER LABEL            UUID                                 FSAVAIL FSUSE% MOUNTPOINTS
nvme0n1                                                                                                
├─nvme0n1p1     vfat        FAT32 BOOT             E87E-D1F1                             405.1M    21% /boot
└─nvme0n1p2     crypto_LUKS 2     laptop-luks      da50083b-f052-454d-b732-718a2a0000a7                
  └─laptop      btrfs             laptop           73e8e5df-4f15-491b-bae1-1096377311d2                /swap
```

```console
[user@system:~]$ btrfs subvolume list /
ID 256 gen 612 top level 5 path @
ID 257 gen 570 top level 5 path @nix
ID 258 gen 464 top level 5 path @persistent
ID 259 gen 570 top level 5 path @swap
ID 260 gen 464 top level 5 path @snapshots
ID 261 gen 12 top level 5 path @-blank
ID 262 gen 464 top level 256 path srv
ID 263 gen 464 top level 256 path var/lib/portables
ID 264 gen 464 top level 256 path var/lib/machines
ID 265 gen 609 top level 256 path tmp
```

```nix
# Relevant configuration/hardware-configuration.nix
fileSystems."/swap" = {
  device = "/dev/disk/by-uuid/73e8e5df-4f15-491b-bae1-1096377311d2";
  fsType = "btrfs";
  options = [ "subvol=@swap" ];
};

swapDevices = [ { device = "/swap/swapfile"; } ]; # 32GiB file for 32GB system memory

boot.resumeDevice = "/dev/disk/by-uuid/73e8e5df-4f15-491b-bae1-1096377311d2";
boot.kernelParams = [ "mem_sleep_default=deep" "resume_offset=533760" ];

services.logind.lidSwitch = "suspend-then-hibernate";
systemd.sleep.extraConfig = "HibernateDelaySec=1h";

boot.initrd.systemd.enable = true; # disabling just this results in working resume from hibernation
```

### Expected behavior
I expect the initrd system to detect that there is an existing saved state and successfully resume to that state. The same way it works currently in the NixOS custom init system. 

### Additional context
I have been unable to find any useful message from the system logs. I have been able to rule the issue down to some difference between the original init system and systemd (I would guess order of hooks, but not sure).

```console
[user@system:~]$ journalctl -xb # same logs before & after trying to resume from hibernation
Jan 28 01:58:27 localhost kernel: PM: hibernation: Registered nosave memory: [mem 0x00000000-0x00000fff]
Jan 28 01:58:27 localhost kernel: PM: hibernation: Registered nosave memory: [mem 0x0009e000-0x0009efff]
Jan 28 01:58:27 localhost kernel: PM: hibernation: Registered nosave memory: [mem 0x000a0000-0x000fffff]
Jan 28 01:58:27 localhost kernel: PM: hibernation: Registered nosave memory: [mem 0x40000000-0x403fffff]
Jan 28 01:58:27 localhost kernel: PM: hibernation: Registered nosave memory: [mem 0x5709a000-0x5709afff]
Jan 28 01:58:27 localhost kernel: PM: hibernation: Registered nosave memory: [mem 0x570a8000-0x570a8fff]
Jan 28 01:58:27 localhost kernel: PM: hibernation: Registered nosave memory: [mem 0x5bd9a000-0x5bd9afff]
Jan 28 01:58:27 localhost kernel: PM: hibernation: Registered nosave memory: [mem 0x5bd9b000-0x5bd9bfff]
Jan 28 01:58:27 localhost kernel: PM: hibernation: Registered nosave memory: [mem 0x66858000-0x66872fff]
Jan 28 01:58:27 localhost kernel: PM: hibernation: Registered nosave memory: [mem 0x6b820000-0x6cf97fff]
Jan 28 01:58:27 localhost kernel: PM: hibernation: Registered nosave memory: [mem 0x6cf98000-0x6d014fff]
Jan 28 01:58:27 localhost kernel: PM: hibernation: Registered nosave memory: [mem 0x6d015000-0x6d989fff]
Jan 28 01:58:27 localhost kernel: PM: hibernation: Registered nosave memory: [mem 0x6d98a000-0x6fffefff]
Jan 28 01:58:27 localhost kernel: PM: hibernation: Registered nosave memory: [mem 0x70000000-0x77ffffff]
Jan 28 01:58:27 localhost kernel: PM: hibernation: Registered nosave memory: [mem 0x78e00000-0x7f7fffff]
Jan 28 01:58:27 localhost kernel: PM: hibernation: Registered nosave memory: [mem 0x7f800000-0xefffffff]
Jan 28 01:58:27 localhost kernel: PM: hibernation: Registered nosave memory: [mem 0xf0000000-0xf7ffffff]
Jan 28 01:58:27 localhost kernel: PM: hibernation: Registered nosave memory: [mem 0xf8000000-0xfdffffff]
Jan 28 01:58:27 localhost kernel: PM: hibernation: Registered nosave memory: [mem 0xfe000000-0xfe010fff]
Jan 28 01:58:27 localhost kernel: PM: hibernation: Registered nosave memory: [mem 0xfe011000-0xfebfffff]
Jan 28 01:58:27 localhost kernel: PM: hibernation: Registered nosave memory: [mem 0xfec00000-0xfec00fff]
Jan 28 01:58:27 localhost kernel: PM: hibernation: Registered nosave memory: [mem 0xfec01000-0xfedfffff]
Jan 28 01:58:27 localhost kernel: PM: hibernation: Registered nosave memory: [mem 0xfee00000-0xfee00fff]
Jan 28 01:58:27 localhost kernel: PM: hibernation: Registered nosave memory: [mem 0xfee01000-0xfeffffff]
Jan 28 01:58:27 localhost kernel: PM: hibernation: Registered nosave memory: [mem 0xff000000-0xffffffff]
...
Jan 28 01:58:34 localhost systemd[1]: Starting Resume from hibernation using device /dev/disk/by-uuid/73e8e5df-4f15-491b-bae1-1096377311d2...
░░ Subject: A start job for unit systemd-hibernate-resume@dev-disk-by\x2duuid-73e8e5df\x2d4f15\x2d491b\x2dbae1\x2d1096377311d2.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit systemd-hibernate-resume@dev-disk-by\x2duuid-73e8e5df\x2d4f15\x2d491b\x2dbae1\x2d1096377311d2.service has begun execution.
░░ 
░░ The job identifier is 18.
Jan 28 01:58:34 localhost kernel: BTRFS info (device dm-0): using crc32c (crc32c-intel) checksum algorithm
Jan 28 01:58:34 localhost kernel: BTRFS info (device dm-0): using free space tree
Jan 28 01:58:34 localhost systemd-hibernate-resume[302]: Could not resume from '/dev/disk/by-uuid/73e8e5df-4f15-491b-bae1-1096377311d2' (254:0).
Jan 28 01:58:34 localhost systemd[1]: systemd-hibernate-resume@dev-disk-by\x2duuid-73e8e5df\x2d4f15\x2d491b\x2dbae1\x2d1096377311d2.service: Deactivated successfully
░░ Subject: Unit succeeded
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ The unit systemd-hibernate-resume@dev-disk-by\x2duuid-73e8e5df\x2d4f15\x2d491b\x2dbae1\x2d1096377311d2.service has successfully entered the 'dead' state.
Jan 28 01:58:34 localhost kernel: PM: Image not found (code -16)
Jan 28 01:58:34 localhost kernel: BTRFS info (device dm-0): enabling ssd optimizations
Jan 28 01:58:34 localhost systemd[1]: Finished Resume from hibernation using device /dev/disk/by-uuid/73e8e5df-4f15-491b-bae1-1096377311d2.
░░ Subject: A start job for unit systemd-hibernate-resume@dev-mapper-omer\x2dlaptop.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit systemd-hibernate-resume@dev-disk-by\x2duuid-73e8e5df\x2d4f15\x2d491b\x2dbae1\x2d1096377311d2.service has finished successfully.
░░ 
░░ The job identifier is 18.


```

### Notify maintainers

@dasJ 
@ElvishJerricco (seem to have done previous work related to hibernation for systemd init on NixOS)

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
- host os: `Linux 6.1.7, NixOS, 23.05 (Stoat), 23.05pre447289.9b97ad7b433`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.12.0`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```


### Additional notes

- Will do further testing tomorrow to see if this issue is specific to encrypted drives.
      > Exact same issue is present on an un-encrypted btrfs drive using a swapfile. Is this perhaps an issue with the way btrfs is interacting? Maybe how the swapfile is interacting?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/213122
