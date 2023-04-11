From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /var/lib/nixos/uid-map corrupted when using nixos-rebuild build-vm many times
Date: Tue, 11 Apr 2023 15:41:05 +0000
Message-ID: <97305.c1503636571@nixpkgs.nixlore.dev>
In-Reply-To: <97305@nixpkgs.nixlore.dev>
References: <97305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97305#issuecomment-1503636571
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also encountered this issue. I run NixOS in a VM running multiple podman containers, one of them is qBittorrent, and it filled the entire rootfs. After enlarging the partition I still cannot log into the system, which lead me to investigate and found this issue.

I'm using btrfs single inside and dup outside of the VM disk, so that might be why it was corrupted.

Checking G/UID map shows the same symptom:
```
root@pve11:~# hexdump /mnt/@/var/lib/nixos/uid-map
0000000 0000 0000 0000 0000 0000 0000 0000 0000
*
0000320 0000 0000 0000 0000 0000 0000          
000032b
root@pve11:~# hexdump /mnt/@/var/lib/nixos/gid-map
0000000 0000 0000 0000 0000 0000 0000 0000 0000
*
0000200 0000 0000 0000 0000 0000 0000 0000     
000020d
```
which is why `update-users-groups.pl` failed as shown in OP's error message. This script is responsible of creating `/etc/passwd`, and as it failed, the system cannot load the user database.

I restored those 2 files from my backup and was able to log into my system again.
