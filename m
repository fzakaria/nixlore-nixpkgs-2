From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Activation script breaks bind mounted files
Date: Sat, 19 Aug 2023 19:38:40 +0000
Message-ID: <247065.c1685091220@nixpkgs.nixlore.dev>
In-Reply-To: <247065@nixpkgs.nixlore.dev>
References: <247065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247065#issuecomment-1685091220
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Much simpler way to reproduce:

```sh
# terminal 1

$ steam-run bash

[lelgenio@monolith:~]$ grep /nixos/etc /proc/self/mountinfo
1008 909 0:32 /nixos/etc/nix /etc/nix ro,nosuid,nodev,noatime master:1 - btrfs /dev/dm-0 rw,compress=zstd:3,ssd,discard=async,space_cache=v2,subvolid=1593,subvol=/nixos
1009 909 0:32 /nixos/etc/passwd /etc/passwd ro,nosuid,nodev,noatime master:1 - btrfs /dev/dm-0 rw,compress=zstd:3,ssd,discard=async,space_cache=v2,subvolid=1593,subvol=/nixos
1010 909 0:32 /nixos/etc/group /etc/group ro,nosuid,nodev,noatime master:1 - btrfs /dev/dm-0 rw,compress=zstd:3,ssd,discard=async,space_cache=v2,subvolid=1593,subvol=/nixos
1011 909 0:32 /nixos/etc/shadow /etc/shadow ro,nosuid,nodev,noatime master:1 - btrfs /dev/dm-0 rw,compress=zstd:3,ssd,discard=async,space_cache=v2,subvolid=1593,subvol=/nixos
1012 909 0:32 /nixos/etc/resolv.conf /etc/resolv.conf ro,nosuid,nodev,noatime master:1 - btrfs /dev/dm-0 rw,compress=zstd:3,ssd,discard=async,space_cache=v2,subvolid=1593,subvol=/nixos
1013 909 0:32 /nixos/etc/profiles /etc/profiles ro,nosuid,nodev,noatime master:1 - btrfs /dev/dm-0 rw,compress=zstd:3,ssd,discard=async,space_cache=v2,subvolid=1593,subvol=/nixos
1014 909 0:32 /nixos/etc/sudoers /etc/sudoers ro,nosuid,nodev,noatime master:1 - btrfs /dev/dm-0 rw,compress=zstd:3,ssd,discard=async,space_cache=v2,subvolid=1593,subvol=/nixos
1015 909 0:32 /nixos/etc/machine-id /etc/machine-id ro,nosuid,nodev,noatime master:1 - btrfs /dev/dm-0 rw,compress=zstd:3,ssd,discard=async,space_cache=v2,subvolid=1593,subvol=/nixos
1016 909 0:32 /nixos/etc/alsa /etc/alsa ro,nosuid,nodev,noatime master:1 - btrfs /dev/dm-0 rw,compress=zstd:3,ssd,discard=async,space_cache=v2,subvolid=1593,subvol=/nixos
1017 909 0:32 /nixos/etc/ssl/certs /etc/ssl/certs ro,nosuid,nodev,noatime master:1 - btrfs /dev/dm-0 rw,compress=zstd:3,ssd,discard=async,space_cache=v2,subvolid=1593,subvol=/nixos
1018 909 0:32 /nixos/etc/pki /etc/pki ro,nosuid,nodev,noatime master:1 - btrfs /dev/dm-0 rw,compress=zstd:3,ssd,discard=async,space_cache=v2,subvolid=1593,subvol=/nixos

[lelgenio@monolith:~]$ steam-run bash

[lelgenio@monolith:~]$ echo two layers of bubblewrap, working fine
two layers of bubblewrap, working fine

[lelgenio@monolith:~]$ exit
exit

[lelgenio@monolith:~]$ echo one layer into bubblewrap, still fine
one layer into bubblewrap, still fine

# terminal 2
$ sudo nixos-rebuild switch --flake blah
....
setting up /etc...
reloading user units for lelgenio...
setting up tmpfiles

# back to terminal 1
[lelgenio@monolith:~]$ grep /nixos/etc /proc/self/mountinfo
1008 909 0:32 /nixos/etc/nix /etc/nix ro,nosuid,nodev,noatime master:1 - btrfs /dev/dm-0 rw,compress=zstd:3,ssd,discard=async,space_cache=v2,subvolid=1593,subvol=/nixos
1009 909 0:32 /nixos/etc/passwd//deleted /etc/passwd ro,nosuid,nodev,noatime master:1 - btrfs /dev/dm-0 rw,compress=zstd:3,ssd,discard=async,space_cache=v2,subvolid=1593,subvol=/nixos
1010 909 0:32 /nixos/etc/group//deleted /etc/group ro,nosuid,nodev,noatime master:1 - btrfs /dev/dm-0 rw,compress=zstd:3,ssd,discard=async,space_cache=v2,subvolid=1593,subvol=/nixos
1011 909 0:32 /nixos/etc/shadow//deleted /etc/shadow ro,nosuid,nodev,noatime master:1 - btrfs /dev/dm-0 rw,compress=zstd:3,ssd,discard=async,space_cache=v2,subvolid=1593,subvol=/nixos
1012 909 0:32 /nixos/etc/resolv.conf /etc/resolv.conf ro,nosuid,nodev,noatime master:1 - btrfs /dev/dm-0 rw,compress=zstd:3,ssd,discard=async,space_cache=v2,subvolid=1593,subvol=/nixos
1013 909 0:32 /nixos/etc/profiles /etc/profiles ro,nosuid,nodev,noatime master:1 - btrfs /dev/dm-0 rw,compress=zstd:3,ssd,discard=async,space_cache=v2,subvolid=1593,subvol=/nixos
1014 909 0:32 /nixos/etc/sudoers//deleted /etc/sudoers ro,nosuid,nodev,noatime master:1 - btrfs /dev/dm-0 rw,compress=zstd:3,ssd,discard=async,space_cache=v2,subvolid=1593,subvol=/nixos
1015 909 0:32 /nixos/etc/machine-id /etc/machine-id ro,nosuid,nodev,noatime master:1 - btrfs /dev/dm-0 rw,compress=zstd:3,ssd,discard=async,space_cache=v2,subvolid=1593,subvol=/nixos
1016 909 0:32 /nixos/etc/alsa /etc/alsa ro,nosuid,nodev,noatime master:1 - btrfs /dev/dm-0 rw,compress=zstd:3,ssd,discard=async,space_cache=v2,subvolid=1593,subvol=/nixos
1017 909 0:32 /nixos/etc/ssl/certs /etc/ssl/certs ro,nosuid,nodev,noatime master:1 - btrfs /dev/dm-0 rw,compress=zstd:3,ssd,discard=async,space_cache=v2,subvolid=1593,subvol=/nixos
1018 909 0:32 /nixos/etc/pki /etc/pki ro,nosuid,nodev,noatime master:1 - btrfs /dev/dm-0 rw,compress=zstd:3,ssd,discard=async,space_cache=v2,subvolid=1593,subvol=/nixos

[lelgenio@monolith:~]$ echo Notice how some files are marked as //deleted
Notice how some files are marked as //deleted

[lelgenio@monolith:~]$ steam-run bash
bwrap: Can't bind mount /oldroot/etc/passwd on /newroot/etc/passwd: Unable to mount source on destination: No such file or directory


```
