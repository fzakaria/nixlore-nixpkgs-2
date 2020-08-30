From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable is blocked because of failing luks-format1 test
Date: Sun, 30 Aug 2020 03:20:04 +0000
Message-ID: <96479.c683370745@nixpkgs.nixlore.dev>
In-Reply-To: <96479@nixpkgs.nixlore.dev>
References: <96479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96479#issuecomment-683370745
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my NixOS machine I get this:

```
Aug 30 07:29:54 nixos-laptop stage-1-init: Passphrase for /dev/disk/by-uuid/***:
Aug 30 07:29:54 nixos-laptop stage-1-init: Verifying passphrase for /dev/disk/by-uuid/***... - success
Aug 30 07:29:54 nixos-laptop stage-1-init: Passphrase for /dev/disk/by-uuid/***: reused
Aug 30 07:29:54 nixos-laptop kernel: random: cryptsetup: uninitialized urandom read (4 bytes read)
Aug 30 07:29:54 nixos-laptop systemd-udevd[141]: dm-0: Conflicting device node '/dev/mapper/luksrootfs1' found, link to '/dev/dm-0' will not be created.
Aug 30 07:29:54 nixos-laptop stage-1-init: Verifying passphrase for /dev/disk/by-uuid/***... - success
Aug 30 07:29:54 nixos-laptop stage-1-init: starting device mapper and LVM...
Aug 30 07:29:54 nixos-laptop kernel: random: lvm: uninitialized urandom read (4 bytes read)
Aug 30 07:29:54 nixos-laptop systemd-udevd[180]: dm-1: Conflicting device node '/dev/mapper/luksrootfs2' found, link to '/dev/dm-1' will not be created.
Aug 30 07:29:54 nixos-laptop kernel: BTRFS: device label NIXOS devid 2 transid 407719 /dev/mapper/luksrootfs2
Aug 30 07:29:54 nixos-laptop kernel: BTRFS: device label NIXOS devid 1 transid 407719 /dev/mapper/luksrootfs1
Aug 30 07:29:54 nixos-laptop stage-1-init: Scanning for Btrfs filesystems
Aug 30 07:29:54 nixos-laptop kernel: random: lvm: uninitialized urandom read (4 bytes read)
Aug 30 07:29:54 nixos-laptop systemd-udevd[124]: ethtool: autonegotiation is unset or enabled, the speed and duplex are not writable.
Aug 30 07:29:54 nixos-laptop systemd-udevd[133]: dm-0: Conflicting device node '/dev/mapper/luksrootfs1' found, link to '/dev/dm-0' will not be created.
Aug 30 07:29:54 nixos-laptop systemd-udevd[178]: dm-1: Conflicting device node '/dev/mapper/luksrootfs2' found, link to '/dev/dm-1' will not be created.
Aug 30 07:29:54 nixos-laptop kernel: random: lvm: uninitialized urandom read (4 bytes read)
Aug 30 07:29:54 nixos-laptop systemd-udevd[135]: ethtool: autonegotiation is unset or enabled, the speed and duplex are not writable.
Aug 30 07:29:54 nixos-laptop systemd-udevd[180]: dm-0: Conflicting device node '/dev/mapper/luksrootfs1' found, link to '/dev/dm-0' will not be created.
Aug 30 07:29:54 nixos-laptop systemd-udevd[124]: dm-1: Conflicting device node '/dev/mapper/luksrootfs2' found, link to '/dev/dm-1' will not be created.
Aug 30 07:29:54 nixos-laptop kernel: random: lvm: uninitialized urandom read (4 bytes read)
Aug 30 07:29:54 nixos-laptop systemd-udevd[141]: ethtool: autonegotiation is unset or enabled, the speed and duplex are not writable.
Aug 30 07:29:54 nixos-laptop systemd-udevd[180]: dm-1: Conflicting device node '/dev/mapper/luksrootfs2' found, link to '/dev/dm-1' will not be created.
Aug 30 07:29:54 nixos-laptop systemd-udevd[178]: dm-0: Conflicting device node '/dev/mapper/luksrootfs1' found, link to '/dev/dm-0' will not be created.
Aug 30 07:29:54 nixos-laptop kernel: random: lvm: uninitialized urandom read (4 bytes read)
Aug 30 07:29:54 nixos-laptop systemd-udevd[133]: ethtool: autonegotiation is unset or enabled, the speed and duplex are not writable.
Aug 30 07:29:54 nixos-laptop systemd-udevd[178]: dm-0: Conflicting device node '/dev/mapper/luksrootfs1' found, link to '/dev/dm-0' will not be created.
Aug 30 07:29:54 nixos-laptop systemd-udevd[125]: dm-1: Conflicting device node '/dev/mapper/luksrootfs2' found, link to '/dev/dm-1' will not be created.
Aug 30 07:29:54 nixos-laptop kernel: random: lvm: uninitialized urandom read (4 bytes read)
Aug 30 07:29:54 nixos-laptop systemd-udevd[129]: ethtool: autonegotiation is unset or enabled, the speed and duplex are not writable.
Aug 30 07:29:54 nixos-laptop systemd-udevd[129]: dm-0: Conflicting device node '/dev/mapper/luksrootfs1' found, link to '/dev/dm-0' will not be created.
Aug 30 07:29:54 nixos-laptop systemd-udevd[180]: dm-1: Conflicting device node '/dev/mapper/luksrootfs2' found, link to '/dev/dm-1' will not be created.
Aug 30 07:29:54 nixos-laptop kernel: random: lvm: uninitialized urandom read (4 bytes read)
Aug 30 07:29:54 nixos-laptop kernel: random: crng init done
Aug 30 07:29:54 nixos-laptop systemd-udevd[140]: ethtool: autonegotiation is unset or enabled, the speed and duplex are not writable.
Aug 30 07:29:54 nixos-laptop systemd-udevd[123]: ethtool: autonegotiation is unset or enabled, the speed and duplex are not writable.
Aug 30 07:29:54 nixos-laptop systemd-udevd[128]: dm-0: Conflicting device node '/dev/mapper/luksrootfs1' found, link to '/dev/dm-0' will not be created.
Aug 30 07:29:54 nixos-laptop systemd-udevd[138]: dm-1: Conflicting device node '/dev/mapper/luksrootfs2' found, link to '/dev/dm-1' will not be created.
```

After all the LUKS containers are unlocked the system continues to boot as normal.
