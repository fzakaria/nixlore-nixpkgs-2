From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Delayed failure with minimal config following official docs: /boot/efi: mount(2) system call failed: No space left on device
Date: Sat, 11 Feb 2023 16:17:44 +0000
Message-ID: <214871.c1426812537@nixpkgs.nixlore.dev>
In-Reply-To: <214871@nixpkgs.nixlore.dev>
References: <214871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214871#issuecomment-1426812537
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I think I figured it out what file is being read.

It's not `/proc/mounts`, I think it's `/proc/self/mountinfo`.

Assuming that is the case, I believe your system is mounting an absolutely huge number of `/run/systemd/unit-root/boot/efi` mountpoints.

Can you show me the output of `cat /proc/self/mountinfo`?

FYI, this is what my system shows:

```
$ cat /proc/self/mountinfo
20 28 0:5 / /dev rw,nosuid shared:8 - devtmpfs devtmpfs rw,size=1122212k,nr_inodes=2802239,mode=755
21 20 0:19 / /dev/pts rw,nosuid,noexec,relatime shared:9 - devpts devpts rw,gid=3,mode=620,ptmxmode=666
22 20 0:20 / /dev/shm rw,nosuid,nodev shared:10 - tmpfs tmpfs rw
23 28 0:21 / /proc rw,nosuid,nodev,noexec,relatime shared:2 - proc proc rw
24 28 0:22 / /run rw,nosuid,nodev shared:11 - tmpfs tmpfs rw,size=5611060k,mode=755
25 24 0:23 / /run/keys rw,nosuid,nodev,relatime shared:12 - ramfs none rw,mode=750
26 24 0:24 / /run/wrappers rw,nodev,relatime shared:13 - tmpfs tmpfs rw,mode=755
27 28 0:25 / /sys rw,nosuid,nodev,noexec,relatime shared:3 - sysfs sysfs rw
28 1 0:26 / / rw,noatime,nodiratime shared:1 - zfs rpool rw,xattr,posixacl
29 28 0:26 /nix/store /nix/store ro,noatime,nodiratime shared:14 - zfs rpool rw,xattr,posixacl
30 27 0:6 / /sys/kernel/security rw,nosuid,nodev,noexec,relatime shared:4 - securityfs securityfs rw
31 27 0:27 / /sys/fs/cgroup rw,nosuid,nodev,noexec,relatime shared:5 - cgroup2 cgroup2 rw,nsdelegate,memory_recursiveprot
32 27 0:28 / /sys/firmware/efi/efivars rw,nosuid,nodev,noexec,relatime shared:6 - efivarfs efivarfs rw
33 27 0:29 / /sys/fs/bpf rw,nosuid,nodev,noexec,relatime shared:7 - bpf bpf rw,mode=700
34 27 0:7 / /sys/kernel/debug rw,nosuid,nodev,noexec,relatime shared:15 - debugfs debugfs rw
35 20 0:17 / /dev/mqueue rw,nosuid,nodev,noexec,relatime shared:16 - mqueue mqueue rw
36 20 0:30 / /dev/hugepages rw,relatime shared:17 - hugetlbfs hugetlbfs rw,pagesize=2M
37 27 0:31 / /sys/kernel/config rw,nosuid,nodev,noexec,relatime shared:18 - configfs configfs rw
38 27 0:32 / /sys/fs/pstore rw,nosuid,nodev,noexec,relatime shared:19 - pstore pstore rw
39 27 0:33 / /sys/fs/fuse/connections rw,nosuid,nodev,noexec,relatime shared:20 - fusectl fusectl rw
85 28 0:34 / /backup rw,noatime,nodiratime shared:43 - zfs rpool/backup rw,xattr,posixacl
88 28 0:35 / /home rw,noatime,nodiratime shared:46 - zfs rpool/home rw,xattr,posixacl
91 28 0:36 / /var/lib/libvirt/images rw,noatime,nodiratime shared:48 - zfs rpool/libvirt rw,xattr,posixacl
94 28 0:37 / /var/lib/docker rw,noatime,nodiratime shared:50 - zfs rpool/docker rw,xattr,posixacl
99 28 259:1 / /uefi rw,noatime,nodiratime shared:52 - vfat /dev/nvme0n1p1 rw,fmask=0077,dmask=0077,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
102 28 0:40 / /boot rw,noatime,nodiratime shared:54 - zfs bpool rw,xattr,noacl
174 28 0:43 / /var/lib/nfs/rpc_pipefs rw,relatime shared:56 - rpc_pipefs sunrpc rw
823 24 0:57 / /run/user/1000 rw,nosuid,nodev,relatime shared:441 - tmpfs tmpfs rw,size=2244420k,nr_inodes=561105,mode=700,uid=1000,gid=100
```

As you can see, I only have 28 entries, which is normal.

But I suspect that if your system has been running for a few days, it will have thousands of entries. If so, I think this could be the underlying problem that you're experiencing, although we'll have to figure out what part of your configuration is causing this issue.
