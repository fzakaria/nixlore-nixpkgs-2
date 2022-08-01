From: "vovanoti" <vovanoti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot build kernel modules against the linux kernel 5.4.17
Date: Mon, 01 Aug 2022 17:28:19 +0000
Message-ID: <184607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184607
X-GitHub-Login: vovanoti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### System information
<html>
<body>

Distribution Name | NixOS
-- | --
Distribution Version | Oracle 8.4
Kernel Version | 5.4.17
Architecture | x86_64
OpenZFS Version | 2.1.5

</body>
</html>

### Steps To Reproduce
Steps to reproduce the behavior:
1. sh autogen.sh
2. ./configure --with-spec=redhat --with-linux=/usr/src/kernels/5.4.17-2102.203.6.el8uek.x86_64 --with-linux-obj=/usr/src/kernels/5.4.17-2102.203.6.el8uek.x86_64
3. make rpm-kmod

### Build log
```
...
checking kernel source directory... /usr/src/kernels/4.18.0-305.17.1.el8_4.x86_64
checking kernel build directory... /usr/src/kernels/4.18.0-305.17.1.el8_4.x86_64
...
```
### Additional context
I'm trying to build kmod packages against the kernel 5.4.17. I specified a kernel in a non-default location with flags --with-linux and --with-linux-obj (as described in the [offical manual](https://openzfs.github.io/openzfs-docs/Developer%20Resources/Building%20ZFS.html#configure-and-build))
Building process passed succesfully but kernel modules installing in the old kernel directory.
I have kernel named 5.4.17-2102.203.6.el8uek.x86_64 and have installed necessary dependencies (such as kernel-uek-devel-5.4.17).
I also tried to delete the kernel-devel package for the old kernel (kernel-devel-4.18.0) or make a symlink from _/usr/src/kernels/5.4.17-2102.203.6.el8uek.x86_64/include/linux_ to _/usr/src/kernels/4.18.0-305.17.1.el8_4.x86_64/include/linux_ but I got errors during the building and nothing is going to help.
Below you can see the output one of the builded kmod packages (and they all (_kmod-zfs-2.1.5-1.el8.x86_64.rpm  kmod-zfs-debuginfo-2.1.5-1.el8.x86_64.rpm  kmod-zfs-devel-2.1.5-1.el8.x86_64.rpm_) get the old kernel version in the path).
All it looks like ./configure starts after make rpm-kmod and change my specifed kernel to the default.
BTW the zfs-dkms-2.1.5 package is building and working fine but I have some issues with it when trying to install lustre-zfs-dkms-2.15.0 so, if it is possible, I want to build zfs kernel module against the kernel 5.4.17. Client zfs packages are fine too.

Kindly asking you to help me to build kmod packages against the specified kernel 5.4.17.
```
[root@K1EYVO zfs]# rpm -ql kmod-zfs-2.1.5-1.el8.x86_64.rpm
/lib/modules/4.18.0-305.17.1.el8_4.x86_64
/lib/modules/4.18.0-305.17.1.el8_4.x86_64/extra
/lib/modules/4.18.0-305.17.1.el8_4.x86_64/extra/zfs
/lib/modules/4.18.0-305.17.1.el8_4.x86_64/extra/zfs/avl
/lib/modules/4.18.0-305.17.1.el8_4.x86_64/extra/zfs/avl/zavl.ko
/lib/modules/4.18.0-305.17.1.el8_4.x86_64/extra/zfs/icp
/lib/modules/4.18.0-305.17.1.el8_4.x86_64/extra/zfs/icp/icp.ko
/lib/modules/4.18.0-305.17.1.el8_4.x86_64/extra/zfs/lua
/lib/modules/4.18.0-305.17.1.el8_4.x86_64/extra/zfs/lua/zlua.ko
/lib/modules/4.18.0-305.17.1.el8_4.x86_64/extra/zfs/nvpair
/lib/modules/4.18.0-305.17.1.el8_4.x86_64/extra/zfs/nvpair/znvpair.ko
/lib/modules/4.18.0-305.17.1.el8_4.x86_64/extra/zfs/spl
/lib/modules/4.18.0-305.17.1.el8_4.x86_64/extra/zfs/spl/spl.ko
/lib/modules/4.18.0-305.17.1.el8_4.x86_64/extra/zfs/unicode
/lib/modules/4.18.0-305.17.1.el8_4.x86_64/extra/zfs/unicode/zunicode.ko
/lib/modules/4.18.0-305.17.1.el8_4.x86_64/extra/zfs/zcommon
/lib/modules/4.18.0-305.17.1.el8_4.x86_64/extra/zfs/zcommon/zcommon.ko
/lib/modules/4.18.0-305.17.1.el8_4.x86_64/extra/zfs/zfs
/lib/modules/4.18.0-305.17.1.el8_4.x86_64/extra/zfs/zfs/zfs.ko
/lib/modules/4.18.0-305.17.1.el8_4.x86_64/extra/zfs/zstd
/lib/modules/4.18.0-305.17.1.el8_4.x86_64/extra/zfs/zstd/zzstd.ko
...
```
[config.log](https://github.com/NixOS/nixpkgs/files/9235938/config.log)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/184607
