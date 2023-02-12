From: "FrostKiwi" <FrostKiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Delayed failure with minimal config following official docs: /boot/efi: mount(2) system call failed: No space left on device
Date: Sun, 12 Feb 2023 12:59:53 +0000
Message-ID: <214871.c1427027148@nixpkgs.nixlore.dev>
In-Reply-To: <214871@nixpkgs.nixlore.dev>
References: <214871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214871#issuecomment-1427027148
X-GitHub-Login: FrostKiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But I suspect your issues will disappear if you get rid of these extra `extraPrepareConfig` `mount` commands and use something similar to my configuration instead.

Thank you thank you so much for the great analysis! This has indeed struck me as odd, when following the [NixOS Root on ZFS](https://openzfs.github.io/openzfs-docs/Getting%20Started/NixOS/Root%20on%20ZFS.html) docs, but as a newcomer to Nix and NixOS I thought I wouldn't screw around and stick to what is documented.

> Can you show me the output of `cat /proc/self/mountinfo`?

You are right! Each invocation of `nixos rebuild switch` makes `/proc/self/mountinfo` longer and longer and longer!
3 days 16 hours of almost idle run-time:
```console
20 29 0:5 / /dev rw,nosuid shared:10 - devtmpfs devtmpfs rw,size=6589200k,nr_inodes=16470489,mode=755
21 20 0:19 / /dev/pts rw,nosuid,noexec,relatime shared:11 - devpts devpts rw,gid=3,mode=620,ptmxmode=666
22 20 0:20 / /dev/shm rw,nosuid,nodev shared:12 - tmpfs tmpfs rw,size=65892000k
23 29 0:21 / /proc rw,nosuid,nodev,noexec,relatime shared:4 - proc proc rw
24 29 0:22 / /run rw,nosuid,nodev shared:13 - tmpfs tmpfs rw,size=32946000k,mode=755
25 24 0:23 / /run/keys rw,nosuid,nodev,relatime shared:14 - ramfs ramfs rw,mode=750
26 24 0:24 / /run/wrappers rw,nodev,relatime shared:15 - tmpfs tmpfs rw,size=65892000k,mode=755
27 29 0:25 / /sys rw,nosuid,nodev,noexec,relatime shared:5 - sysfs sysfs rw
29 1 0:27 / / rw,relatime shared:1 - zfs rpool/nixos/root rw,xattr,posixacl
30 29 0:28 / /var/lib rw,relatime shared:2 - zfs rpool/nixos/var/lib rw,xattr,posixacl
31 29 0:29 / /var/log rw,relatime shared:3 - zfs rpool/nixos/var/log rw,xattr,posixacl
32 29 0:27 /nix/store /nix/store ro,relatime shared:16 - zfs rpool/nixos/root rw,xattr,posixacl
33 27 0:6 / /sys/kernel/security rw,nosuid,nodev,noexec,relatime shared:6 - securityfs securityfs rw
34 27 0:30 / /sys/fs/cgroup rw,nosuid,nodev,noexec,relatime shared:7 - cgroup2 cgroup2 rw,nsdelegate,memory_recursiveprot
35 27 0:31 / /sys/firmware/efi/efivars rw,nosuid,nodev,noexec,relatime shared:8 - efivarfs efivarfs rw
36 27 0:32 / /sys/fs/bpf rw,nosuid,nodev,noexec,relatime shared:9 - bpf bpf rw,mode=700
37 20 0:17 / /dev/mqueue rw,nosuid,nodev,noexec,relatime shared:17 - mqueue mqueue rw
39 20 0:33 / /dev/hugepages rw,relatime shared:18 - hugetlbfs hugetlbfs rw,pagesize=2M
38 27 0:7 / /sys/kernel/debug rw,nosuid,nodev,noexec,relatime shared:19 - debugfs debugfs rw
40 27 0:34 / /sys/fs/pstore rw,nosuid,nodev,noexec,relatime shared:20 - pstore pstore rw
41 27 0:35 / /sys/fs/fuse/connections rw,nosuid,nodev,noexec,relatime shared:21 - fusectl fusectl rw
42 27 0:36 / /sys/kernel/config rw,nosuid,nodev,noexec,relatime shared:22 - configfs configfs rw
43 29 0:37 / /home rw,relatime shared:23 - zfs rpool/nixos/home rw,xattr,posixacl
96 29 0:39 / /boot rw,nodev,relatime shared:48 - zfs bpool/nixos/root rw,xattr,posixacl
99 96 259:6 / /boot/efis/nvme-Samsung_SSD_980_PRO_1TB_S5GXNX0T966731K-part1 rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
102 96 259:1 / /boot/efis/nvme-Samsung_SSD_980_PRO_1TB_S5GXNX0T966732E-part1 rw,relatime shared:54 - vfat /dev/nvme0n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
105 96 259:6 / /boot/efi rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
108 29 0:40 / /tank1 rw,relatime shared:57 - zfs tank1 rw,xattr,posixacl
576 24 0:50 / /run/user/78 rw,nosuid,nodev,relatime shared:297 - tmpfs tmpfs rw,size=13178396k,nr_inodes=3294599,mode=700,uid=78,gid=78
593 576 0:51 / /run/user/78/gvfs rw,nosuid,nodev,relatime shared:324 - fuse.gvfsd-fuse gvfsd-fuse rw,user_id=78,group_id=78
603 24 0:53 / /run/user/1000 rw,nosuid,nodev,relatime shared:209 - tmpfs tmpfs rw,size=13178396k,nr_inodes=3294599,mode=700,uid=1000,gid=100
```
running nixos-rebuild switch once
```console
20 29 0:5 / /dev rw,nosuid shared:10 - devtmpfs devtmpfs rw,size=6589200k,nr_inodes=16470489,mode=755
21 20 0:19 / /dev/pts rw,nosuid,noexec,relatime shared:11 - devpts devpts rw,gid=3,mode=620,ptmxmode=666
22 20 0:20 / /dev/shm rw,nosuid,nodev shared:12 - tmpfs tmpfs rw,size=65892000k
23 29 0:21 / /proc rw,nosuid,nodev,noexec,relatime shared:4 - proc proc rw
24 29 0:22 / /run rw,nosuid,nodev shared:13 - tmpfs tmpfs rw,size=32946000k,mode=755
25 24 0:23 / /run/keys rw,nosuid,nodev,relatime shared:14 - ramfs ramfs rw,mode=750
26 24 0:24 / /run/wrappers rw,nodev,relatime shared:15 - tmpfs tmpfs rw,size=65892000k,mode=755
27 29 0:25 / /sys rw,nosuid,nodev,noexec,relatime shared:5 - sysfs sysfs rw
29 1 0:27 / / rw,relatime shared:1 - zfs rpool/nixos/root rw,xattr,posixacl
30 29 0:28 / /var/lib rw,relatime shared:2 - zfs rpool/nixos/var/lib rw,xattr,posixacl
31 29 0:29 / /var/log rw,relatime shared:3 - zfs rpool/nixos/var/log rw,xattr,posixacl
32 29 0:27 /nix/store /nix/store ro,relatime shared:16 - zfs rpool/nixos/root rw,xattr,posixacl
33 27 0:6 / /sys/kernel/security rw,nosuid,nodev,noexec,relatime shared:6 - securityfs securityfs rw
34 27 0:30 / /sys/fs/cgroup rw,nosuid,nodev,noexec,relatime shared:7 - cgroup2 cgroup2 rw,nsdelegate,memory_recursiveprot
35 27 0:31 / /sys/firmware/efi/efivars rw,nosuid,nodev,noexec,relatime shared:8 - efivarfs efivarfs rw
36 27 0:32 / /sys/fs/bpf rw,nosuid,nodev,noexec,relatime shared:9 - bpf bpf rw,mode=700
37 20 0:17 / /dev/mqueue rw,nosuid,nodev,noexec,relatime shared:17 - mqueue mqueue rw
39 20 0:33 / /dev/hugepages rw,relatime shared:18 - hugetlbfs hugetlbfs rw,pagesize=2M
38 27 0:7 / /sys/kernel/debug rw,nosuid,nodev,noexec,relatime shared:19 - debugfs debugfs rw
40 27 0:34 / /sys/fs/pstore rw,nosuid,nodev,noexec,relatime shared:20 - pstore pstore rw
41 27 0:35 / /sys/fs/fuse/connections rw,nosuid,nodev,noexec,relatime shared:21 - fusectl fusectl rw
42 27 0:36 / /sys/kernel/config rw,nosuid,nodev,noexec,relatime shared:22 - configfs configfs rw
43 29 0:37 / /home rw,relatime shared:23 - zfs rpool/nixos/home rw,xattr,posixacl
96 29 0:39 / /boot rw,nodev,relatime shared:48 - zfs bpool/nixos/root rw,xattr,posixacl
99 96 259:6 / /boot/efis/nvme-Samsung_SSD_980_PRO_1TB_S5GXNX0T966731K-part1 rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
102 96 259:1 / /boot/efis/nvme-Samsung_SSD_980_PRO_1TB_S5GXNX0T966732E-part1 rw,relatime shared:54 - vfat /dev/nvme0n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
105 96 259:6 / /boot/efi rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
108 29 0:40 / /tank1 rw,relatime shared:57 - zfs tank1 rw,xattr,posixacl
576 24 0:50 / /run/user/78 rw,nosuid,nodev,relatime shared:297 - tmpfs tmpfs rw,size=13178396k,nr_inodes=3294599,mode=700,uid=78,gid=78
593 576 0:51 / /run/user/78/gvfs rw,nosuid,nodev,relatime shared:324 - fuse.gvfsd-fuse gvfsd-fuse rw,user_id=78,group_id=78
603 24 0:53 / /run/user/1000 rw,nosuid,nodev,relatime shared:209 - tmpfs tmpfs rw,size=13178396k,nr_inodes=3294599,mode=700,uid=1000,gid=100
584 105 259:6 / /boot/efi rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
700 99 259:6 / /boot/efis/nvme-Samsung_SSD_980_PRO_1TB_S5GXNX0T966731K-part1 rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
```
running nixos-rebuild switch twice
```console
[20 29 0:5 / /dev rw,nosuid shared:10 - devtmpfs devtmpfs rw,size=6589200k,nr_inodes=16470489,mode=755
21 20 0:19 / /dev/pts rw,nosuid,noexec,relatime shared:11 - devpts devpts rw,gid=3,mode=620,ptmxmode=666
22 20 0:20 / /dev/shm rw,nosuid,nodev shared:12 - tmpfs tmpfs rw,size=65892000k
23 29 0:21 / /proc rw,nosuid,nodev,noexec,relatime shared:4 - proc proc rw
24 29 0:22 / /run rw,nosuid,nodev shared:13 - tmpfs tmpfs rw,size=32946000k,mode=755
25 24 0:23 / /run/keys rw,nosuid,nodev,relatime shared:14 - ramfs ramfs rw,mode=750
26 24 0:24 / /run/wrappers rw,nodev,relatime shared:15 - tmpfs tmpfs rw,size=65892000k,mode=755
27 29 0:25 / /sys rw,nosuid,nodev,noexec,relatime shared:5 - sysfs sysfs rw
29 1 0:27 / / rw,relatime shared:1 - zfs rpool/nixos/root rw,xattr,posixacl
30 29 0:28 / /var/lib rw,relatime shared:2 - zfs rpool/nixos/var/lib rw,xattr,posixacl
31 29 0:29 / /var/log rw,relatime shared:3 - zfs rpool/nixos/var/log rw,xattr,posixacl
32 29 0:27 /nix/store /nix/store ro,relatime shared:16 - zfs rpool/nixos/root rw,xattr,posixacl
33 27 0:6 / /sys/kernel/security rw,nosuid,nodev,noexec,relatime shared:6 - securityfs securityfs rw
34 27 0:30 / /sys/fs/cgroup rw,nosuid,nodev,noexec,relatime shared:7 - cgroup2 cgroup2 rw,nsdelegate,memory_recursiveprot
35 27 0:31 / /sys/firmware/efi/efivars rw,nosuid,nodev,noexec,relatime shared:8 - efivarfs efivarfs rw
36 27 0:32 / /sys/fs/bpf rw,nosuid,nodev,noexec,relatime shared:9 - bpf bpf rw,mode=700
37 20 0:17 / /dev/mqueue rw,nosuid,nodev,noexec,relatime shared:17 - mqueue mqueue rw
39 20 0:33 / /dev/hugepages rw,relatime shared:18 - hugetlbfs hugetlbfs rw,pagesize=2M
38 27 0:7 / /sys/kernel/debug rw,nosuid,nodev,noexec,relatime shared:19 - debugfs debugfs rw
40 27 0:34 / /sys/fs/pstore rw,nosuid,nodev,noexec,relatime shared:20 - pstore pstore rw
41 27 0:35 / /sys/fs/fuse/connections rw,nosuid,nodev,noexec,relatime shared:21 - fusectl fusectl rw
42 27 0:36 / /sys/kernel/config rw,nosuid,nodev,noexec,relatime shared:22 - configfs configfs rw
43 29 0:37 / /home rw,relatime shared:23 - zfs rpool/nixos/home rw,xattr,posixacl
96 29 0:39 / /boot rw,nodev,relatime shared:48 - zfs bpool/nixos/root rw,xattr,posixacl
99 96 259:6 / /boot/efis/nvme-Samsung_SSD_980_PRO_1TB_S5GXNX0T966731K-part1 rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
102 96 259:1 / /boot/efis/nvme-Samsung_SSD_980_PRO_1TB_S5GXNX0T966732E-part1 rw,relatime shared:54 - vfat /dev/nvme0n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
105 96 259:6 / /boot/efi rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
108 29 0:40 / /tank1 rw,relatime shared:57 - zfs tank1 rw,xattr,posixacl
576 24 0:50 / /run/user/78 rw,nosuid,nodev,relatime shared:297 - tmpfs tmpfs rw,size=13178396k,nr_inodes=3294599,mode=700,uid=78,gid=78
593 576 0:51 / /run/user/78/gvfs rw,nosuid,nodev,relatime shared:324 - fuse.gvfsd-fuse gvfsd-fuse rw,user_id=78,group_id=78
603 24 0:53 / /run/user/1000 rw,nosuid,nodev,relatime shared:209 - tmpfs tmpfs rw,size=13178396k,nr_inodes=3294599,mode=700,uid=1000,gid=100
584 105 259:6 / /boot/efi rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
700 99 259:6 / /boot/efis/nvme-Samsung_SSD_980_PRO_1TB_S5GXNX0T966731K-part1 rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro](https://dpaste.com/EYMPLSU57.txt)
```
running nixos-rebuild switch three times
```console
20 29 0:5 / /dev rw,nosuid shared:10 - devtmpfs devtmpfs rw,size=6589200k,nr_inodes=16470489,mode=755
21 20 0:19 / /dev/pts rw,nosuid,noexec,relatime shared:11 - devpts devpts rw,gid=3,mode=620,ptmxmode=666
22 20 0:20 / /dev/shm rw,nosuid,nodev shared:12 - tmpfs tmpfs rw,size=65892000k
23 29 0:21 / /proc rw,nosuid,nodev,noexec,relatime shared:4 - proc proc rw
24 29 0:22 / /run rw,nosuid,nodev shared:13 - tmpfs tmpfs rw,size=32946000k,mode=755
25 24 0:23 / /run/keys rw,nosuid,nodev,relatime shared:14 - ramfs ramfs rw,mode=750
26 24 0:24 / /run/wrappers rw,nodev,relatime shared:15 - tmpfs tmpfs rw,size=65892000k,mode=755
27 29 0:25 / /sys rw,nosuid,nodev,noexec,relatime shared:5 - sysfs sysfs rw
29 1 0:27 / / rw,relatime shared:1 - zfs rpool/nixos/root rw,xattr,posixacl
30 29 0:28 / /var/lib rw,relatime shared:2 - zfs rpool/nixos/var/lib rw,xattr,posixacl
31 29 0:29 / /var/log rw,relatime shared:3 - zfs rpool/nixos/var/log rw,xattr,posixacl
32 29 0:27 /nix/store /nix/store ro,relatime shared:16 - zfs rpool/nixos/root rw,xattr,posixacl
33 27 0:6 / /sys/kernel/security rw,nosuid,nodev,noexec,relatime shared:6 - securityfs securityfs rw
34 27 0:30 / /sys/fs/cgroup rw,nosuid,nodev,noexec,relatime shared:7 - cgroup2 cgroup2 rw,nsdelegate,memory_recursiveprot
35 27 0:31 / /sys/firmware/efi/efivars rw,nosuid,nodev,noexec,relatime shared:8 - efivarfs efivarfs rw
36 27 0:32 / /sys/fs/bpf rw,nosuid,nodev,noexec,relatime shared:9 - bpf bpf rw,mode=700
37 20 0:17 / /dev/mqueue rw,nosuid,nodev,noexec,relatime shared:17 - mqueue mqueue rw
39 20 0:33 / /dev/hugepages rw,relatime shared:18 - hugetlbfs hugetlbfs rw,pagesize=2M
38 27 0:7 / /sys/kernel/debug rw,nosuid,nodev,noexec,relatime shared:19 - debugfs debugfs rw
40 27 0:34 / /sys/fs/pstore rw,nosuid,nodev,noexec,relatime shared:20 - pstore pstore rw
41 27 0:35 / /sys/fs/fuse/connections rw,nosuid,nodev,noexec,relatime shared:21 - fusectl fusectl rw
42 27 0:36 / /sys/kernel/config rw,nosuid,nodev,noexec,relatime shared:22 - configfs configfs rw
43 29 0:37 / /home rw,relatime shared:23 - zfs rpool/nixos/home rw,xattr,posixacl
96 29 0:39 / /boot rw,nodev,relatime shared:48 - zfs bpool/nixos/root rw,xattr,posixacl
99 96 259:6 / /boot/efis/nvme-Samsung_SSD_980_PRO_1TB_S5GXNX0T966731K-part1 rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
102 96 259:1 / /boot/efis/nvme-Samsung_SSD_980_PRO_1TB_S5GXNX0T966732E-part1 rw,relatime shared:54 - vfat /dev/nvme0n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
105 96 259:6 / /boot/efi rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
108 29 0:40 / /tank1 rw,relatime shared:57 - zfs tank1 rw,xattr,posixacl
576 24 0:50 / /run/user/78 rw,nosuid,nodev,relatime shared:297 - tmpfs tmpfs rw,size=13178396k,nr_inodes=3294599,mode=700,uid=78,gid=78
593 576 0:51 / /run/user/78/gvfs rw,nosuid,nodev,relatime shared:324 - fuse.gvfsd-fuse gvfsd-fuse rw,user_id=78,group_id=78
603 24 0:53 / /run/user/1000 rw,nosuid,nodev,relatime shared:209 - tmpfs tmpfs rw,size=13178396k,nr_inodes=3294599,mode=700,uid=1000,gid=100
584 802 259:6 / /boot/efi rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
700 804 259:6 / /boot/efis/nvme-Samsung_SSD_980_PRO_1TB_S5GXNX0T966731K-part1 rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
467 811 259:6 / /boot/efi rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
732 809 259:6 / /boot/efis/nvme-Samsung_SSD_980_PRO_1TB_S5GXNX0T966731K-part1 rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
473 807 259:6 / /boot/efi rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
469 813 259:6 / /boot/efis/nvme-Samsung_SSD_980_PRO_1TB_S5GXNX0T966731K-part1 rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
798 467 259:6 / /boot/efi rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
813 700 259:6 / /boot/efis/nvme-Samsung_SSD_980_PRO_1TB_S5GXNX0T966731K-part1 rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
811 584 259:6 / /boot/efi rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
809 99 259:6 / /boot/efis/nvme-Samsung_SSD_980_PRO_1TB_S5GXNX0T966731K-part1 rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
807 105 259:6 / /boot/efi rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
804 732 259:6 / /boot/efis/nvme-Samsung_SSD_980_PRO_1TB_S5GXNX0T966731K-part1 rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
802 473 259:6 / /boot/efi rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
800 469 259:6 / /boot/efis/nvme-Samsung_SSD_980_PRO_1TB_S5GXNX0T966731K-part1 rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
```
running nixos-rebuild switch four times
```console
20 29 0:5 / /dev rw,nosuid shared:10 - devtmpfs devtmpfs rw,size=6589200k,nr_inodes=16470489,mode=755
21 20 0:19 / /dev/pts rw,nosuid,noexec,relatime shared:11 - devpts devpts rw,gid=3,mode=620,ptmxmode=666
22 20 0:20 / /dev/shm rw,nosuid,nodev shared:12 - tmpfs tmpfs rw,size=65892000k
23 29 0:21 / /proc rw,nosuid,nodev,noexec,relatime shared:4 - proc proc rw
24 29 0:22 / /run rw,nosuid,nodev shared:13 - tmpfs tmpfs rw,size=32946000k,mode=755
25 24 0:23 / /run/keys rw,nosuid,nodev,relatime shared:14 - ramfs ramfs rw,mode=750
26 24 0:24 / /run/wrappers rw,nodev,relatime shared:15 - tmpfs tmpfs rw,size=65892000k,mode=755
27 29 0:25 / /sys rw,nosuid,nodev,noexec,relatime shared:5 - sysfs sysfs rw
29 1 0:27 / / rw,relatime shared:1 - zfs rpool/nixos/root rw,xattr,posixacl
30 29 0:28 / /var/lib rw,relatime shared:2 - zfs rpool/nixos/var/lib rw,xattr,posixacl
31 29 0:29 / /var/log rw,relatime shared:3 - zfs rpool/nixos/var/log rw,xattr,posixacl
32 29 0:27 /nix/store /nix/store ro,relatime shared:16 - zfs rpool/nixos/root rw,xattr,posixacl
33 27 0:6 / /sys/kernel/security rw,nosuid,nodev,noexec,relatime shared:6 - securityfs securityfs rw
34 27 0:30 / /sys/fs/cgroup rw,nosuid,nodev,noexec,relatime shared:7 - cgroup2 cgroup2 rw,nsdelegate,memory_recursiveprot
35 27 0:31 / /sys/firmware/efi/efivars rw,nosuid,nodev,noexec,relatime shared:8 - efivarfs efivarfs rw
36 27 0:32 / /sys/fs/bpf rw,nosuid,nodev,noexec,relatime shared:9 - bpf bpf rw,mode=700
37 20 0:17 / /dev/mqueue rw,nosuid,nodev,noexec,relatime shared:17 - mqueue mqueue rw
39 20 0:33 / /dev/hugepages rw,relatime shared:18 - hugetlbfs hugetlbfs rw,pagesize=2M
38 27 0:7 / /sys/kernel/debug rw,nosuid,nodev,noexec,relatime shared:19 - debugfs debugfs rw
40 27 0:34 / /sys/fs/pstore rw,nosuid,nodev,noexec,relatime shared:20 - pstore pstore rw
41 27 0:35 / /sys/fs/fuse/connections rw,nosuid,nodev,noexec,relatime shared:21 - fusectl fusectl rw
42 27 0:36 / /sys/kernel/config rw,nosuid,nodev,noexec,relatime shared:22 - configfs configfs rw
43 29 0:37 / /home rw,relatime shared:23 - zfs rpool/nixos/home rw,xattr,posixacl
96 29 0:39 / /boot rw,nodev,relatime shared:48 - zfs bpool/nixos/root rw,xattr,posixacl
99 96 259:6 / /boot/efis/nvme-Samsung_SSD_980_PRO_1TB_S5GXNX0T966731K-part1 rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
102 96 259:1 / /boot/efis/nvme-Samsung_SSD_980_PRO_1TB_S5GXNX0T966732E-part1 rw,relatime shared:54 - vfat /dev/nvme0n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
105 96 259:6 / /boot/efi rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
108 29 0:40 / /tank1 rw,relatime shared:57 - zfs tank1 rw,xattr,posixacl
576 24 0:50 / /run/user/78 rw,nosuid,nodev,relatime shared:297 - tmpfs tmpfs rw,size=13178396k,nr_inodes=3294599,mode=700,uid=78,gid=78
593 576 0:51 / /run/user/78/gvfs rw,nosuid,nodev,relatime shared:324 - fuse.gvfsd-fuse gvfsd-fuse rw,user_id=78,group_id=78
603 24 0:53 / /run/user/1000 rw,nosuid,nodev,relatime shared:209 - tmpfs tmpfs rw,size=13178396k,nr_inodes=3294599,mode=700,uid=1000,gid=100
584 946 259:6 / /boot/efi rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
700 948 259:6 / /boot/efis/nvme-Samsung_SSD_980_PRO_1TB_S5GXNX0T966731K-part1 rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
467 955 259:6 / /boot/efi rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
732 953 259:6 / /boot/efis/nvme-Samsung_SSD_980_PRO_1TB_S5GXNX0T966731K-part1 rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
473 951 259:6 / /boot/efi rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
469 957 259:6 / /boot/efis/nvme-Samsung_SSD_980_PRO_1TB_S5GXNX0T966731K-part1 rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
798 971 259:6 / /boot/efi rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
813 970 259:6 / /boot/efis/nvme-Samsung_SSD_980_PRO_1TB_S5GXNX0T966731K-part1 rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
811 968 259:6 / /boot/efi rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
809 966 259:6 / /boot/efis/nvme-Samsung_SSD_980_PRO_1TB_S5GXNX0T966731K-part1 rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
807 964 259:6 / /boot/efi rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
804 961 259:6 / /boot/efis/nvme-Samsung_SSD_980_PRO_1TB_S5GXNX0T966731K-part1 rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
802 959 259:6 / /boot/efi rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
800 973 259:6 / /boot/efis/nvme-Samsung_SSD_980_PRO_1TB_S5GXNX0T966731K-part1 rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
942 798 259:6 / /boot/efi rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
973 469 259:6 / /boot/efis/nvme-Samsung_SSD_980_PRO_1TB_S5GXNX0T966731K-part1 rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
971 467 259:6 / /boot/efi rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
970 700 259:6 / /boot/efis/nvme-Samsung_SSD_980_PRO_1TB_S5GXNX0T966731K-part1 rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
968 584 259:6 / /boot/efi rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
966 99 259:6 / /boot/efis/nvme-Samsung_SSD_980_PRO_1TB_S5GXNX0T966731K-part1 rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
964 105 259:6 / /boot/efi rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
961 732 259:6 / /boot/efis/nvme-Samsung_SSD_980_PRO_1TB_S5GXNX0T966731K-part1 rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
959 473 259:6 / /boot/efi rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
957 813 259:6 / /boot/efis/nvme-Samsung_SSD_980_PRO_1TB_S5GXNX0T966731K-part1 rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
955 811 259:6 / /boot/efi rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
953 809 259:6 / /boot/efis/nvme-Samsung_SSD_980_PRO_1TB_S5GXNX0T966731K-part1 rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
951 807 259:6 / /boot/efi rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
948 804 259:6 / /boot/efis/nvme-Samsung_SSD_980_PRO_1TB_S5GXNX0T966731K-part1 rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
946 802 259:6 / /boot/efi rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
944 800 259:6 / /boot/efis/nvme-Samsung_SSD_980_PRO_1TB_S5GXNX0T966731K-part1 rw,relatime shared:52 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
```
Ohh, funnily enough, this code block was removed two days ago: https://github.com/openzfs/openzfs-docs/commit/1211e98faf1f37af1de5eb8f3ce0a1c87f71a0e6
So I'll try to adopt revised config first.

edit:
I went with the changes of the docs https://github.com/openzfs/openzfs-docs/commit/1211e98faf1f37af1de5eb8f3ce0a1c87f71a0e6 and now it does not grow the `/proc/self/mountinfo` infinitely anymore. Seems to be good. Only one single new entry gets added by `nixos-rebuild switch` and it stays that way, even after running it many times.
Fresh restart
```console
20 29 0:5 / /dev rw,nosuid shared:10 - devtmpfs devtmpfs rw,size=6589200k,nr_inodes=16470488,mode=755
21 20 0:19 / /dev/pts rw,nosuid,noexec,relatime shared:11 - devpts devpts rw,gid=3,mode=620,ptmxmode=666
22 20 0:20 / /dev/shm rw,nosuid,nodev shared:12 - tmpfs tmpfs rw
23 29 0:21 / /proc rw,nosuid,nodev,noexec,relatime shared:4 - proc proc rw
24 29 0:22 / /run rw,nosuid,nodev shared:13 - tmpfs tmpfs rw,size=32946000k,mode=755
25 24 0:23 / /run/keys rw,nosuid,nodev,relatime shared:14 - ramfs ramfs rw,mode=750
26 24 0:24 / /run/wrappers rw,nodev,relatime shared:15 - tmpfs tmpfs rw,mode=755
27 29 0:25 / /sys rw,nosuid,nodev,noexec,relatime shared:5 - sysfs sysfs rw
29 1 0:27 / / rw,relatime shared:1 - zfs rpool/nixos/root rw,xattr,posixacl
30 29 0:28 / /var/lib rw,relatime shared:2 - zfs rpool/nixos/var/lib rw,xattr,posixacl
31 29 0:29 / /var/log rw,relatime shared:3 - zfs rpool/nixos/var/log rw,xattr,posixacl
32 29 0:27 /nix/store /nix/store ro,relatime shared:16 - zfs rpool/nixos/root rw,xattr,posixacl
33 27 0:6 / /sys/kernel/security rw,nosuid,nodev,noexec,relatime shared:6 - securityfs securityfs rw
34 27 0:30 / /sys/fs/cgroup rw,nosuid,nodev,noexec,relatime shared:7 - cgroup2 cgroup2 rw,nsdelegate,memory_recursiveprot
35 27 0:31 / /sys/firmware/efi/efivars rw,nosuid,nodev,noexec,relatime shared:8 - efivarfs efivarfs rw
36 27 0:32 / /sys/fs/bpf rw,nosuid,nodev,noexec,relatime shared:9 - bpf bpf rw,mode=700
37 20 0:17 / /dev/mqueue rw,nosuid,nodev,noexec,relatime shared:17 - mqueue mqueue rw
38 27 0:7 / /sys/kernel/debug rw,nosuid,nodev,noexec,relatime shared:18 - debugfs debugfs rw
39 20 0:33 / /dev/hugepages rw,relatime shared:19 - hugetlbfs hugetlbfs rw,pagesize=2M
40 27 0:34 / /sys/fs/pstore rw,nosuid,nodev,noexec,relatime shared:20 - pstore pstore rw
41 27 0:35 / /sys/fs/fuse/connections rw,nosuid,nodev,noexec,relatime shared:21 - fusectl fusectl rw
42 27 0:36 / /sys/kernel/config rw,nosuid,nodev,noexec,relatime shared:22 - configfs configfs rw
92 29 0:37 / /home rw,relatime shared:47 - zfs rpool/nixos/home rw,xattr,posixacl
96 29 0:39 / /boot rw,nodev,relatime shared:50 - zfs bpool/nixos/root rw,xattr,posixacl
99 96 0:40 / /boot/efis/nvme-Samsung_SSD_980_PRO_1TB_S5GXNX0T966731K-part1 rw,relatime shared:52 - autofs systemd-1 rw,fd=188,pgrp=1,timeout=60,minproto=5,maxproto=5,direct,pipe_ino=14523
102 96 0:41 / /boot/efis/nvme-Samsung_SSD_980_PRO_1TB_S5GXNX0T966732E-part1 rw,relatime shared:54 - autofs systemd-1 rw,fd=189,pgrp=1,timeout=60,minproto=5,maxproto=5,direct,pipe_ino=17598
105 99 259:6 / /boot/efis/nvme-Samsung_SSD_980_PRO_1TB_S5GXNX0T966731K-part1 rw,relatime shared:56 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
108 96 259:6 / /boot/efi rw,relatime shared:56 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
111 29 0:42 / /tank1 rw,relatime shared:59 - zfs tank1 rw,xattr,posixacl
592 24 0:52 / /run/user/78 rw,nosuid,nodev,relatime shared:304 - tmpfs tmpfs rw,size=13178400k,nr_inodes=3294600,mode=700,uid=78,gid=78
609 592 0:53 / /run/user/78/gvfs rw,nosuid,nodev,relatime shared:332 - fuse.gvfsd-fuse gvfsd-fuse rw,user_id=78,group_id=78
699 24 0:55 / /run/user/1000 rw,nosuid,nodev,relatime shared:214 - tmpfs tmpfs rw,size=13178400k,nr_inodes=3294600,mode=700,uid=1000,gid=100
```
Running nixos-rebuild switch five times
```console
20 29 0:5 / /dev rw,nosuid shared:10 - devtmpfs devtmpfs rw,size=6589200k,nr_inodes=16470488,mode=755
21 20 0:19 / /dev/pts rw,nosuid,noexec,relatime shared:11 - devpts devpts rw,gid=3,mode=620,ptmxmode=666
22 20 0:20 / /dev/shm rw,nosuid,nodev shared:12 - tmpfs tmpfs rw
23 29 0:21 / /proc rw,nosuid,nodev,noexec,relatime shared:4 - proc proc rw
24 29 0:22 / /run rw,nosuid,nodev shared:13 - tmpfs tmpfs rw,size=32946000k,mode=755
25 24 0:23 / /run/keys rw,nosuid,nodev,relatime shared:14 - ramfs ramfs rw,mode=750
26 24 0:24 / /run/wrappers rw,nodev,relatime shared:15 - tmpfs tmpfs rw,mode=755
27 29 0:25 / /sys rw,nosuid,nodev,noexec,relatime shared:5 - sysfs sysfs rw
29 1 0:27 / / rw,relatime shared:1 - zfs rpool/nixos/root rw,xattr,posixacl
30 29 0:28 / /var/lib rw,relatime shared:2 - zfs rpool/nixos/var/lib rw,xattr,posixacl
31 29 0:29 / /var/log rw,relatime shared:3 - zfs rpool/nixos/var/log rw,xattr,posixacl
32 29 0:27 /nix/store /nix/store ro,relatime shared:16 - zfs rpool/nixos/root rw,xattr,posixacl
33 27 0:6 / /sys/kernel/security rw,nosuid,nodev,noexec,relatime shared:6 - securityfs securityfs rw
34 27 0:30 / /sys/fs/cgroup rw,nosuid,nodev,noexec,relatime shared:7 - cgroup2 cgroup2 rw,nsdelegate,memory_recursiveprot
35 27 0:31 / /sys/firmware/efi/efivars rw,nosuid,nodev,noexec,relatime shared:8 - efivarfs efivarfs rw
36 27 0:32 / /sys/fs/bpf rw,nosuid,nodev,noexec,relatime shared:9 - bpf bpf rw,mode=700
37 20 0:17 / /dev/mqueue rw,nosuid,nodev,noexec,relatime shared:17 - mqueue mqueue rw
38 27 0:7 / /sys/kernel/debug rw,nosuid,nodev,noexec,relatime shared:18 - debugfs debugfs rw
39 20 0:33 / /dev/hugepages rw,relatime shared:19 - hugetlbfs hugetlbfs rw,pagesize=2M
40 27 0:34 / /sys/fs/pstore rw,nosuid,nodev,noexec,relatime shared:20 - pstore pstore rw
41 27 0:35 / /sys/fs/fuse/connections rw,nosuid,nodev,noexec,relatime shared:21 - fusectl fusectl rw
42 27 0:36 / /sys/kernel/config rw,nosuid,nodev,noexec,relatime shared:22 - configfs configfs rw
92 29 0:37 / /home rw,relatime shared:47 - zfs rpool/nixos/home rw,xattr,posixacl
96 29 0:39 / /boot rw,nodev,relatime shared:50 - zfs bpool/nixos/root rw,xattr,posixacl
99 96 0:40 / /boot/efis/nvme-Samsung_SSD_980_PRO_1TB_S5GXNX0T966731K-part1 rw,relatime shared:52 - autofs systemd-1 rw,fd=188,pgrp=1,timeout=60,minproto=5,maxproto=5,direct,pipe_ino=14523
102 96 0:41 / /boot/efis/nvme-Samsung_SSD_980_PRO_1TB_S5GXNX0T966732E-part1 rw,relatime shared:54 - autofs systemd-1 rw,fd=189,pgrp=1,timeout=60,minproto=5,maxproto=5,direct,pipe_ino=17598
105 99 259:6 / /boot/efis/nvme-Samsung_SSD_980_PRO_1TB_S5GXNX0T966731K-part1 rw,relatime shared:56 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
108 96 259:6 / /boot/efi rw,relatime shared:56 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
111 29 0:42 / /tank1 rw,relatime shared:59 - zfs tank1 rw,xattr,posixacl
592 24 0:52 / /run/user/78 rw,nosuid,nodev,relatime shared:304 - tmpfs tmpfs rw,size=13178400k,nr_inodes=3294600,mode=700,uid=78,gid=78
609 592 0:53 / /run/user/78/gvfs rw,nosuid,nodev,relatime shared:332 - fuse.gvfsd-fuse gvfsd-fuse rw,user_id=78,group_id=78
699 24 0:55 / /run/user/1000 rw,nosuid,nodev,relatime shared:214 - tmpfs tmpfs rw,size=13178400k,nr_inodes=3294600,mode=700,uid=1000,gid=100
619 102 259:2 / /boot/efis/nvme-Samsung_SSD_980_PRO_1TB_S5GXNX0T966732E-part1 rw,relatime shared:388 - vfat /dev/nvme0n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
```
Seems promising. Will close the issue if it runs well for a couple of days.
