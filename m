From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/proxmox-lxc: use hostname provided by proxmox
Date: Wed, 04 May 2022 19:31:27 +0000
Message-ID: <164698.c1117743170@nixpkgs.nixlore.dev>
In-Reply-To: <164698@nixpkgs.nixlore.dev>
References: <164698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164698#issuecomment-1117743170
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[illustris@illustris-thinkpad:~/src/nixos-generators]$ rsync -avh --progress $(nixos-generate -I nixpkgs=/home/illustris/src/nixpkgs/.worktree/proxmox-lxc -f proxmox-lxc) root@192.168.122.77:/var/lib/vz/template/cache/pve_hostname.tar.xz
sending incremental file list
nixos-system-x86_64-linux.tar.xz
        124.94M 100%   66.93MB/s    0:00:01 (xfr#1, to-chk=0/1)

sent 108.64M bytes  received 78.39K bytes  31.06M bytes/sec
total size is 124.94M  speedup is 1.15

[illustris@illustris-thinkpad:~/src/nixos-generators]$ cat managehostname.nix
{
        proxmoxLXC.manageHostname = true;
        networking.hostName = "nixos-test-hostname";
}

[illustris@illustris-thinkpad:~/src/nixos-generators]$ rsync -avh --progress $(nixos-generate -I nixpkgs=/home/illustris/src/nixpkgs/.worktree/proxmox-lxc -f proxmox-lxc -c managehostname.nix) root@192.168.122.77:/var/lib/vz/template/cache/nixos_hostname.tar.xz
sending incremental file list

sent 78 bytes  received 12 bytes  180.00 bytes/sec
total size is 120.72M  speedup is 1,341,327.11

[illustris@illustris-thinkpad:~/src/nixos-generators]$ ssh root@192.168.122.77
Linux pve 5.15.30-2-pve #1 SMP PVE 5.15.30-3 (Fri, 22 Apr 2022 18:08:27 +0200) x86_64

The programs included with the Debian GNU/Linux system are free software;
the exact distribution terms for each program are described in the
individual files in /usr/share/doc/*/copyright.

Debian GNU/Linux comes with ABSOLUTELY NO WARRANTY, to the extent
permitted by applicable law.

root@pve:~# pct create 100 local:vztmpl/pve_hostname.tar.xz --features nesting=1 --storage local-lvm --hostname pve-test-hostname
  Logical volume "vm-100-disk-0" created.
Creating filesystem with 1048576 4k blocks and 262144 inodes
Filesystem UUID: 310cf413-cdc6-4a5e-9d07-0d34b9f64486
Superblock backups stored on blocks:
        32768, 98304, 163840, 229376, 294912, 819200, 884736
extracting archive '/var/lib/vz/template/cache/pve_hostname.tar.xz'
Total bytes read: 791418880 (755MiB, 65MiB/s)
Architecture detection failed: open '/bin/sh' failed: No such file or directory

Falling back to amd64.
Use `pct set VMID --arch ARCH` to change.
root@pve:~# pct start 100
root@pve:~# pct enter 100
sh-5.1# /bin/sh -l

[root@pve-test-hostname:~]# hostname
pve-test-hostname

[root@pve-test-hostname:~]#
logout
sh-5.1#
exit

root@pve:~# pct create 101 local:vztmpl/nixos_hostname.tar.xz --features nesting=1 --storage local-lvm --hostname test
  Logical volume "vm-101-disk-0" created.
Creating filesystem with 1048576 4k blocks and 262144 inodes
Filesystem UUID: d0778f6e-9ff6-47ed-ab9a-6cad9d5a4df7
Superblock backups stored on blocks:
        32768, 98304, 163840, 229376, 294912, 819200, 884736
extracting archive '/var/lib/vz/template/cache/nixos_hostname.tar.xz'
Total bytes read: 771450880 (736MiB, 63MiB/s)
Architecture detection failed: open '/bin/sh' failed: No such file or directory

Falling back to amd64.
Use `pct set VMID --arch ARCH` to change.
root@pve:~# pct start 101
root@pve:~# pct enter 101
sh-5.1# /bin/sh -l

[root@nixos-test-hostname:~]#
logout
sh-5.1#
exit
root@pve:~#
logout
Connection to 192.168.122.77 closed.
```

Should work on pve-container 4.1-5 and newer. The latest proxmox 7.2 iso comes with 4.2-1.
