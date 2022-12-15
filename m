From: "olebedev" <olebedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The `vips` package slows down at the factor of 1.5 in `nixpkgs`
Date: Thu, 15 Dec 2022 03:18:04 +0000
Message-ID: <206180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206180
X-GitHub-Login: olebedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Can anyone help to understand what is the issue with that?

The `vips` from `nixpkgs` is 1.5 times slower than the one that is built on Ubuntu manually. Here are strace runs for a `vips` call on both the Ubuntu based and `nixpkgs` based build:

ubuntu, linked to the 2.27 version of libc (click to expand)
```
% time     seconds  usecs/call     calls    errors syscall
------ ----------- ----------- --------- --------- ----------------
 30.56    0.043618         109       401           futex
 16.03    0.022881         101       226           mmap
 13.18    0.018817         105       180           mprotect
  8.69    0.012398         110       113        11 openat
  7.23    0.010321         101       102           fstat
  6.73    0.009611          94       102           close
  6.60    0.009417         100        94           read
  6.42    0.009158         103        89        88 access
  0.93    0.001329         266         5           write
  0.59    0.000842         140         6           getdents
  0.58    0.000832         104         8           brk
  0.57    0.000818         136         6           munmap
  0.37    0.000525         131         4           stat
  0.32    0.000453         113         4           clock_gettime
  0.22    0.000317         317         1           execve
  0.22    0.000311         156         2           rt_sigaction
  0.15    0.000219         219         1           rt_sigprocmask
  0.14    0.000193          97         2         2 statfs
  0.13    0.000192         192         1           prlimit64
  0.09    0.000124         124         1           set_robust_list
  0.07    0.000096          96         1           set_tid_address
  0.06    0.000085          85         1           gettimeofday
  0.06    0.000085          85         1           sched_getaffinity
  0.06    0.000084          84         1           arch_prctl
------ ----------- ----------- --------- --------- ----------------
100.00    0.142726                  1352       101 total
```
nixpkgs, linked to the 2.34 version of libc (click to expand)
```
% time     seconds  usecs/call     calls    errors syscall
------ ----------- ----------- --------- --------- ----------------
 43.08    0.190352         100      1903      1766 openat
 19.44    0.085899          97       879       711 newfstatat
 12.91    0.057071         103       551           mmap
 10.37    0.045839         109       420           futex
  4.21    0.018613         110       169           mprotect
  3.34    0.014767          98       150           read
  3.01    0.013317          97       137           close
  2.29    0.010110         105        96           pread64
  0.29    0.001282         256         5           write
  0.23    0.000995          99        10           getdents64
  0.21    0.000944         104         9           brk
  0.12    0.000526         131         4           clock_gettime
  0.10    0.000455         227         2         2 statfs
  0.07    0.000306         306         1           execve
  0.06    0.000268          89         3         2 access
  0.06    0.000261         130         2           getpid
  0.04    0.000180         180         1           munmap
  0.04    0.000167          83         2           sched_getaffinity
  0.03    0.000113         113         1           set_robust_list
  0.02    0.000093          92         1           prlimit64
  0.02    0.000093          92         1           getrandom
  0.02    0.000091          91         1           arch_prctl
  0.02    0.000087          86         1           set_tid_address
  0.02    0.000078          78         1           gettimeofday
------ ----------- ----------- --------- --------- ----------------
100.00    0.441907                  4350      2481 total
```
From the above, it can be seen that the nix one spends a ton of time performing file-related syscalls (`openat`/`newfstatat`). Looking at the actual syscall traces, this is very clearly us spending time in dynamically loading files:

(click to expand)
```
execve("/usr/bin/vips", ["vips"], 0x7ffe242e4f30 /* 19 vars */) = 0
brk(NULL)                               = 0x11b5000
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f9a07a58000
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f9a07a56000
access("/etc/ld-nix.so.preload", R_OK)  = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/fh1019l8g7mfq6487w7vv545p6cl47dy-vips-8.12.2/lib/glibc-hwcaps/x86-64-v3/libvips.so.42", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/fh1019l8g7mfq6487w7vv545p6cl47dy-vips-8.12.2/lib/glibc-hwcaps/x86-64-v3", 0x7fff15392160, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/fh1019l8g7mfq6487w7vv545p6cl47dy-vips-8.12.2/lib/glibc-hwcaps/x86-64-v2/libvips.so.42", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/fh1019l8g7mfq6487w7vv545p6cl47dy-vips-8.12.2/lib/glibc-hwcaps/x86-64-v2", 0x7fff15392160, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/fh1019l8g7mfq6487w7vv545p6cl47dy-vips-8.12.2/lib/tls/haswell/x86_64/libvips.so.42", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/fh1019l8g7mfq6487w7vv545p6cl47dy-vips-8.12.2/lib/tls/haswell/x86_64", 0x7fff15392160, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/fh1019l8g7mfq6487w7vv545p6cl47dy-vips-8.12.2/lib/tls/haswell/libvips.so.42", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/fh1019l8g7mfq6487w7vv545p6cl47dy-vips-8.12.2/lib/tls/haswell", 0x7fff15392160, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/fh1019l8g7mfq6487w7vv545p6cl47dy-vips-8.12.2/lib/tls/x86_64/libvips.so.42", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/fh1019l8g7mfq6487w7vv545p6cl47dy-vips-8.12.2/lib/tls/x86_64", 0x7fff15392160, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/fh1019l8g7mfq6487w7vv545p6cl47dy-vips-8.12.2/lib/tls/libvips.so.42", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/fh1019l8g7mfq6487w7vv545p6cl47dy-vips-8.12.2/lib/tls", 0x7fff15392160, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/fh1019l8g7mfq6487w7vv545p6cl47dy-vips-8.12.2/lib/haswell/x86_64/libvips.so.42", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/fh1019l8g7mfq6487w7vv545p6cl47dy-vips-8.12.2/lib/haswell/x86_64", 0x7fff15392160, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/fh1019l8g7mfq6487w7vv545p6cl47dy-vips-8.12.2/lib/haswell/libvips.so.42", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/fh1019l8g7mfq6487w7vv545p6cl47dy-vips-8.12.2/lib/haswell", 0x7fff15392160, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/fh1019l8g7mfq6487w7vv545p6cl47dy-vips-8.12.2/lib/x86_64/libvips.so.42", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/fh1019l8g7mfq6487w7vv545p6cl47dy-vips-8.12.2/lib/x86_64", 0x7fff15392160, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/fh1019l8g7mfq6487w7vv545p6cl47dy-vips-8.12.2/lib/libvips.so.42", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
```
As shown, it tries to load `libvips.so.42` from within the `vips` package in the nix store in this order:
- ❌ `$out/lib/glibc-hwcaps/x86-64-v3/libvips.so.42`
- ❌ `$out/lib/glibc-hwcaps/x86-64-v2/libvips.so.42`
- ❌ `$out/lib/tls/haswell/x86_64/libvips.so.42`
- ❌ `$out/lib/tls/libvips.so.42`
- ❌ `$out/lib/tls/x86_64/libvips.so.42`
- ❌ `$out/lib/tls/libvips.so.42`
- ❌ `$out/lib/haswell/x86_64/libvips.so.42`
- ❌ `$out/lib/haswell/libvips.so.42`
- ❌  `$out/lib/x86_64/libvips.so.42`
- ✅ `$out/lib/libvips.so.42`

... finally found and loaded it.

Searching those dirs is a feature of modern dynamic loading: https://www.phoronix.com/news/GNU-C-Library-2.33.

#### I am wondering how is that possible, given the `nixpkgs#glibc` is patched in order to remove the dynamic linking feature along with the ld.cache feature, please correct me if I am wrong.

### Expected behavior
The `vips` process doesn't do dynamic lookups as described but loads libraries by an absolute path as declared in its ELF headers.

### Additional context
I also found that building `vips` package in `nixpkgs` over the older `glibc` of version 2.32 reduces the number of such lookups but does not fully get rid of them:

nixpkgs, linked to the 2.32 version of libc (click to expand)
```
% time     seconds  usecs/call     calls    errors syscall
------ ----------- ----------- --------- --------- ----------------
 41.82    0.027232          23      1181      1086 openat
 15.10    0.009834          26       375           futex
 14.68    0.009558          23       399           mmap
 14.03    0.009136          21       429       406 stat
  4.18    0.002723          21       124           mprotect
  3.17    0.002064          18       109           read
  2.93    0.001907          19        96           fstat
  2.81    0.001830          19        95           close
  0.34    0.000223          44         5           write
  0.31    0.000205         205         1           execve
  0.14    0.000090          15         6           getdents64
  0.13    0.000086          12         7           brk
  0.10    0.000063          12         5           clock_gettime
  0.08    0.000054          54         1           munmap
  0.06    0.000041          20         2           getpid
  0.05    0.000033          16         2         2 access
  0.03    0.000018          18         1           arch_prctl
  0.02    0.000016           8         2           sched_getaffinity
  0.00    0.000000           0         2           rt_sigaction
  0.00    0.000000           0         1           rt_sigprocmask
  0.00    0.000000           0         1           gettimeofday
  0.00    0.000000           0         2         2 statfs
  0.00    0.000000           0         1           set_tid_address
  0.00    0.000000           0         1           set_robust_list
  0.00    0.000000           0         1           prlimit64
------ ----------- ----------- --------- --------- ----------------
100.00    0.065113                  2849      1496 total
```
As shown, the number of `openat` system calls remains the same, but the `newfstatat` ones disappeared.

Carbon copy to:
@KoviRobi - the `vips` package maintainer.
@edolstra, @Ma27 - the `glibc` package maintainers.
@CanvaMatt - who found this abnormal behavior and did all the straces above.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/206180
