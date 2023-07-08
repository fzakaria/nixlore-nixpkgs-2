From: "skykanin" <skykanin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: nvidia module requires `pkgsi686Linux.nvidia-vaapi-driver` to be built
Date: Sat, 08 Jul 2023 10:51:20 +0000
Message-ID: <241539.c1627103531@nixpkgs.nixlore.dev>
In-Reply-To: <241539@nixpkgs.nixlore.dev>
References: <241539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241539#issuecomment-1627103531
X-GitHub-Login: skykanin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```sh
$ findmnt
TARGET                                                  SOURCE                                                             FSTYPE      OPTIONS
/                                                       /dev/disk/by-uuid/9d9ea324-965f-43af-bba6-c45a225f8fd5             ext4        rw,relatime
├─/dev                                                  devtmpfs                                                           devtmpfs    rw,nosuid,size=816412k,nr_inodes=2038711,mode=755
│ ├─/dev/pts                                            devpts                                                             devpts      rw,nosuid,noexec,relatime,gid=3,mode=620,ptmxmode=666
│ ├─/dev/shm                                            tmpfs                                                              tmpfs       rw,nosuid,nodev,size=8164096k
│ ├─/dev/mqueue                                         mqueue                                                             mqueue      rw,nosuid,nodev,noexec,relatime
│ └─/dev/hugepages                                      hugetlbfs                                                          hugetlbfs   rw,relatime,pagesize=2M
├─/proc                                                 proc                                                               proc        rw,nosuid,nodev,noexec,relatime
│ └─/proc/sys/fs/binfmt_misc                            systemd-1                                                          autofs      rw,relatime,fd=66,pgrp=1,timeout=0,minproto=5,maxproto=5,direct,pipe_ino=12750
│   └─/proc/sys/fs/binfmt_misc                          binfmt_misc                                                        binfmt_misc rw,nosuid,nodev,noexec,relatime
├─/run                                                  tmpfs                                                              tmpfs       rw,nosuid,nodev,size=4082048k,mode=755
│ ├─/run/keys                                           ramfs                                                              ramfs       rw,nosuid,nodev,relatime,mode=750
│ ├─/run/wrappers                                       tmpfs                                                              tmpfs       rw,nodev,relatime,size=8164096k,mode=755
│ ├─/run/user/1000                                      tmpfs                                                              tmpfs       rw,nosuid,nodev,relatime,size=1632816k,nr_inodes=408204,mode=700,uid=1000,gid=100
│ ├─/run/credentials/systemd-tmpfiles-setup-dev.service ramfs                                                              ramfs       ro,nosuid,nodev,noexec,relatime,mode=700
│ ├─/run/credentials/systemd-tmpfiles-setup.service     ramfs                                                              ramfs       ro,nosuid,nodev,noexec,relatime,mode=700
│ └─/run/credentials/systemd-sysctl.service             ramfs                                                              ramfs       ro,nosuid,nodev,noexec,relatime,mode=700
├─/sys                                                  sysfs                                                              sysfs       rw,nosuid,nodev,noexec,relatime
│ ├─/sys/kernel/security                                securityfs                                                         securityfs  rw,nosuid,nodev,noexec,relatime
│ ├─/sys/fs/cgroup                                      cgroup2                                                            cgroup2     rw,nosuid,nodev,noexec,relatime,nsdelegate,memory_recursiveprot
│ ├─/sys/fs/pstore                                      pstore                                                             pstore      rw,nosuid,nodev,noexec,relatime
│ ├─/sys/firmware/efi/efivars                           efivarfs                                                           efivarfs    rw,nosuid,nodev,noexec,relatime
│ ├─/sys/fs/bpf                                         bpf                                                                bpf         rw,nosuid,nodev,noexec,relatime,mode=700
│ ├─/sys/kernel/debug                                   debugfs                                                            debugfs     rw,nosuid,nodev,noexec,relatime
│ ├─/sys/kernel/config                                  configfs                                                           configfs    rw,nosuid,nodev,noexec,relatime
│ └─/sys/fs/fuse/connections                            fusectl                                                            fusectl     rw,nosuid,nodev,noexec,relatime
├─/nix/store                                            /dev/disk/by-uuid/9d9ea324-965f-43af-bba6-c45a225f8fd5[/nix/store] ext4        ro,relatime
├─/mnt/win                                              /dev/nvme0n1p2                                                     fuseblk     rw,relatime,user_id=0,group_id=0,default_permissions,allow_other,blksize=4096
├─/boot                                                 /dev/sdd1                                                          vfat        rw,relatime,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
├─/mnt/media                                            /dev/sdc2                                                          fuseblk     rw,relatime,user_id=0,group_id=0,allow_other,blksize=4096
└─/mnt/media2                                           /dev/sda1[/root]                                                   btrfs       rw,relatime,space_cache,subvolid=1256,subvol=/root
```
