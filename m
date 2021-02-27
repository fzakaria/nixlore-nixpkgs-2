From: "epigramengineer" <epigramengineer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to launch with `You are missing the following 32-bit libraries, and Steam may not run: libc.so.6`
Date: Sat, 27 Feb 2021 02:08:35 +0000
Message-ID: <108163.c786985765@nixpkgs.nixlore.dev>
In-Reply-To: <108163@nixpkgs.nixlore.dev>
References: <108163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108163#issuecomment-786985765
X-GitHub-Login: epigramengineer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's an strace:

```
execve("/home/user/.nix-profile/bin/steam", ["steam"], 0x7ffd483709e0 /* 67 vars */) = 0
brk(NULL)                               = 0xe84000
access("/etc/ld-nix.so.preload", R_OK)  = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35/lib/tls/haswell/x86_64/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35/lib/tls/haswell/x86_64", 0x7ffd76573cd0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35/lib/tls/haswell/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35/lib/tls/haswell", 0x7ffd76573cd0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35/lib/tls/x86_64/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35/lib/tls/x86_64", 0x7ffd76573cd0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35/lib/tls/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35/lib/tls", 0x7ffd76573cd0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35/lib/haswell/x86_64/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35/lib/haswell/x86_64", 0x7ffd76573cd0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35/lib/haswell/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35/lib/haswell", 0x7ffd76573cd0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35/lib/x86_64/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35/lib/x86_64", 0x7ffd76573cd0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35/lib/libdl.so.2", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0 \21\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=18432, ...}) = 0
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f20749b7000
mmap(NULL, 16528, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f20749b2000
mmap(0x7f20749b3000, 4096, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1000) = 0x7f20749b3000
mmap(0x7f20749b4000, 4096, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2000) = 0x7f20749b4000
mmap(0x7f20749b5000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2000) = 0x7f20749b5000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\3\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0000\177\2\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=2076736, ...}) = 0
mmap(NULL, 1835568, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f20747f1000
mprotect(0x7f2074817000, 1642496, PROT_NONE) = 0
mmap(0x7f2074817000, 1327104, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x26000) = 0x7f2074817000
mmap(0x7f207495b000, 311296, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x16a000) = 0x7f207495b000
mmap(0x7f20749a8000, 24576, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1b6000) = 0x7f20749a8000
mmap(0x7f20749ae000, 12848, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7f20749ae000
close(3)                                = 0
mmap(NULL, 12288, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f20747ee000
arch_prctl(ARCH_SET_FS, 0x7f20747ee740) = 0
mprotect(0x7f20749a8000, 12288, PROT_READ) = 0
mprotect(0x7f20749b5000, 4096, PROT_READ) = 0
mprotect(0x4c6000, 8192, PROT_READ)     = 0
mprotect(0x7f20749e3000, 4096, PROT_READ) = 0
openat(AT_FDCWD, "/dev/tty", O_RDWR|O_NONBLOCK) = 3
close(3)                                = 0
brk(NULL)                               = 0xe84000
brk(0xe85000)                           = 0xe85000
openat(AT_FDCWD, "/run/current-system/sw/lib/locale/locale-archive", O_RDONLY|O_CLOEXEC) = 3
fstat(3, {st_mode=S_IFREG|0444, st_size=219733840, ...}) = 0
mmap(NULL, 219733840, PROT_READ, MAP_PRIVATE, 3, 0) = 0x7f2067660000
close(3)                                = 0
brk(0xe86000)                           = 0xe86000
brk(0xe87000)                           = 0xe87000
brk(0xe88000)                           = 0xe88000
getuid()                                = 1000
getgid()                                = 100
geteuid()                               = 1000
getegid()                               = 100
rt_sigprocmask(SIG_BLOCK, NULL, [], 8)  = 0
ioctl(-1, TIOCGPGRP, 0x7ffd7657496c)    = -1 EBADF (Bad file descriptor)
sysinfo({uptime=195, loads=[19584, 18304, 7712], totalram=16569229312, freeram=13513015296, sharedram=102129664, bufferram=256634880, totalswap=8589910016, freeswap=8589910016, procs=598, totalhigh=0, freehigh=0, mem_unit=1}) = 0
rt_sigaction(SIGCHLD, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7f207482d3a0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=0}, 8) = 0
rt_sigaction(SIGCHLD, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7f207482d3a0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7f207482d3a0}, 8) = 0
rt_sigaction(SIGINT, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f207482d3a0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=0}, 8) = 0
rt_sigaction(SIGINT, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f207482d3a0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f207482d3a0}, 8) = 0
rt_sigaction(SIGQUIT, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f207482d3a0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=0}, 8) = 0
rt_sigaction(SIGQUIT, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f207482d3a0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f207482d3a0}, 8) = 0
rt_sigaction(SIGTSTP, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f207482d3a0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=0}, 8) = 0
rt_sigaction(SIGTSTP, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f207482d3a0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f207482d3a0}, 8) = 0
rt_sigaction(SIGTTIN, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f207482d3a0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=0}, 8) = 0
rt_sigaction(SIGTTIN, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f207482d3a0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f207482d3a0}, 8) = 0
rt_sigaction(SIGTTOU, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f207482d3a0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=0}, 8) = 0
rt_sigaction(SIGTTOU, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f207482d3a0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f207482d3a0}, 8) = 0
rt_sigprocmask(SIG_BLOCK, NULL, [], 8)  = 0
rt_sigaction(SIGQUIT, {sa_handler=SIG_IGN, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f207482d3a0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f207482d3a0}, 8) = 0
uname({sysname="Linux", nodename="nixtop", ...}) = 0
brk(0xe8c000)                           = 0xe8c000
brk(0xe8e000)                           = 0xe8e000
brk(0xe90000)                           = 0xe90000
brk(0xe91000)                           = 0xe91000
brk(0xe92000)                           = 0xe92000
brk(0xe93000)                           = 0xe93000
brk(0xe94000)                           = 0xe94000
brk(0xe95000)                           = 0xe95000
brk(0xe96000)                           = 0xe96000
brk(0xe97000)                           = 0xe97000
stat("/home/user", {st_mode=S_IFDIR|0700, st_size=4096, ...}) = 0
stat(".", {st_mode=S_IFDIR|0700, st_size=4096, ...}) = 0
stat("/home", {st_mode=S_IFDIR|0755, st_size=4096, ...}) = 0
stat("/home/user", {st_mode=S_IFDIR|0700, st_size=4096, ...}) = 0
stat("/home/user", {st_mode=S_IFDIR|0700, st_size=4096, ...}) = 0
getpid()                                = 3796
openat(AT_FDCWD, "/nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35/lib/gconv/gconv-modules.cache", O_RDONLY) = -1 ENOENT (No such file or directory)
brk(0xe98000)                           = 0xe98000
openat(AT_FDCWD, "/nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35/lib/gconv/gconv-modules", O_RDONLY|O_CLOEXEC) = 3
fstat(3, {st_mode=S_IFREG|0444, st_size=56353, ...}) = 0
brk(0xe9a000)                           = 0xe9a000
read(3, "# GNU libc iconv configuration.\n"..., 4096) = 4096
brk(0xe9b000)                           = 0xe9b000
brk(0xe9c000)                           = 0xe9c000
brk(0xe9d000)                           = 0xe9d000
read(3, "B1002//\tJUS_I.B1.002//\nmodule\tJU"..., 4096) = 4096
brk(0xe9e000)                           = 0xe9e000
brk(0xe9f000)                           = 0xe9f000
brk(0xea0000)                           = 0xea0000
brk(0xea1000)                           = 0xea1000
read(3, "\tISO-IR-110//\t\tISO-8859-4//\nalia"..., 4096) = 4096
brk(0xea2000)                           = 0xea2000
brk(0xea3000)                           = 0xea3000
brk(0xea4000)                           = 0xea4000
brk(0xea5000)                           = 0xea5000
read(3, "\t\t\tISO-8859-14//\nalias\tISO_8859-"..., 4096) = 4096
brk(0xea6000)                           = 0xea6000
brk(0xea7000)                           = 0xea7000
brk(0xea8000)                           = 0xea8000
brk(0xea9000)                           = 0xea9000
brk(0xeaa000)                           = 0xeaa000
read(3, "DIC-ES//\nalias\tEBCDICES//\t\tEBCDI"..., 4096) = 4096
brk(0xeab000)                           = 0xeab000
brk(0xeac000)                           = 0xeac000
brk(0xead000)                           = 0xead000
brk(0xeae000)                           = 0xeae000
brk(0xeaf000)                           = 0xeaf000
read(3, "CDIC-CP-ES//\t\tIBM284//\nalias\tCSI"..., 4096) = 4096
brk(0xeb0000)                           = 0xeb0000
brk(0xeb1000)                           = 0xeb1000
brk(0xeb2000)                           = 0xeb2000
brk(0xeb3000)                           = 0xeb3000
brk(0xeb4000)                           = 0xeb4000
read(3, "\t\tIBM863//\nalias\tOSF1002035F//\t\t"..., 4096) = 4096
brk(0xeb5000)                           = 0xeb5000
brk(0xeb6000)                           = 0xeb6000
brk(0xeb7000)                           = 0xeb7000
brk(0xeb8000)                           = 0xeb8000
brk(0xeb9000)                           = 0xeb9000
read(3, "937//\t\tIBM937//\nmodule\tIBM937//\t"..., 4096) = 4096
brk(0xeba000)                           = 0xeba000
brk(0xebb000)                           = 0xebb000
brk(0xebc000)                           = 0xebc000
brk(0xebd000)                           = 0xebd000
read(3, "UJIS//\t\t\tEUC-JP//\nmodule\tEUC-JP/"..., 4096) = 4096
brk(0xebe000)                           = 0xebe000
brk(0xebf000)                           = 0xebf000
brk(0xec0000)                           = 0xec0000
brk(0xec1000)                           = 0xec1000
brk(0xec2000)                           = 0xec2000
read(3, "lias\tISO2022CN//\t\tISO-2022-CN//\n"..., 4096) = 4096
brk(0xec3000)                           = 0xec3000
brk(0xec4000)                           = 0xec4000
brk(0xec5000)                           = 0xec5000
brk(0xec6000)                           = 0xec6000
read(3, "O_5427-EXT//\nalias\tISO_5427EXT//"..., 4096) = 4096
brk(0xec7000)                           = 0xec7000
brk(0xec8000)                           = 0xec8000
brk(0xec9000)                           = 0xec9000
brk(0xeca000)                           = 0xeca000
brk(0xecb000)                           = 0xecb000
read(3, "ost\nmodule\tMAC-SAMI//\t\tINTERNAL\t"..., 4096) = 4096
brk(0xecc000)                           = 0xecc000
brk(0xecd000)                           = 0xecd000
brk(0xece000)                           = 0xece000
brk(0xecf000)                           = 0xecf000
read(3, "112//\t\tINTERNAL\t\tIBM1112\t\t1\nmodu"..., 4096) = 4096
brk(0xed0000)                           = 0xed0000
brk(0xed1000)                           = 0xed1000
brk(0xed2000)                           = 0xed2000
brk(0xed3000)                           = 0xed3000
brk(0xed4000)                           = 0xed4000
read(3, "s\tCP9448//\t\tIBM9448//\nalias\tCSIB"..., 4096) = 3105
brk(0xed5000)                           = 0xed5000
brk(0xed6000)                           = 0xed6000
brk(0xed7000)                           = 0xed7000
read(3, "", 4096)                       = 0
close(3)                                = 0
getppid()                               = 3793
getpid()                                = 3796
brk(0xed8000)                           = 0xed8000
brk(0xed9000)                           = 0xed9000
getpgrp()                               = 3793
ioctl(2, TIOCGPGRP, [3793])             = 0
rt_sigaction(SIGCHLD, {sa_handler=0x4464b0, sa_mask=[], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7f207482d3a0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7f207482d3a0}, 8) = 0
prlimit64(0, RLIMIT_NPROC, NULL, {rlim_cur=63140, rlim_max=63140}) = 0
brk(0xeda000)                           = 0xeda000
brk(0xedb000)                           = 0xedb000
brk(0xedc000)                           = 0xedc000
brk(0xedd000)                           = 0xedd000
rt_sigprocmask(SIG_BLOCK, NULL, [], 8)  = 0
brk(0xede000)                           = 0xede000
brk(0xedf000)                           = 0xedf000
openat(AT_FDCWD, "/home/user/.nix-profile/bin/steam", O_RDONLY) = 3
stat("/home/user/.nix-profile/bin/steam", {st_mode=S_IFREG|0555, st_size=2041, ...}) = 0
ioctl(3, TCGETS, 0x7ffd76574910)        = -1 ENOTTY (Inappropriate ioctl for device)
lseek(3, 0, SEEK_CUR)                   = 0
read(3, "#!/nix/store/cwnwyy82wrq53820z6y"..., 80) = 80
lseek(3, 0, SEEK_SET)                   = 0
prlimit64(0, RLIMIT_NOFILE, NULL, {rlim_cur=1024, rlim_max=512*1024}) = 0
fcntl(255, F_GETFD)                     = -1 EBADF (Bad file descriptor)
dup2(3, 255)                            = 255
close(3)                                = 0
fcntl(255, F_SETFD, FD_CLOEXEC)         = 0
fcntl(255, F_GETFL)                     = 0x8000 (flags O_RDONLY|O_LARGEFILE)
fstat(255, {st_mode=S_IFREG|0555, st_size=2041, ...}) = 0
lseek(255, 0, SEEK_CUR)                 = 0
brk(0xee0000)                           = 0xee0000
brk(0xee1000)                           = 0xee1000
read(255, "#!/nix/store/cwnwyy82wrq53820z6y"..., 2041) = 2041
brk(0xee2000)                           = 0xee2000
openat(AT_FDCWD, "/nix/store/x9s3g5l0zyb3263mziilamjy8xc3h02q-steam-fhs/", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 3
fstat(3, {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
brk(0xef2000)                           = 0xef2000
getdents64(3, 0xee2038 /* 10 entries */, 32768) = 264
getdents64(3, 0xee2038 /* 0 entries */, 32768) = 0
brk(0xee2000)                           = 0xee2000
close(3)                                = 0
brk(0xee3000)                           = 0xee3000
stat("/nix/store/x9s3g5l0zyb3263mziilamjy8xc3h02q-steam-fhs/etc", {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
openat(AT_FDCWD, "/nix/store/x9s3g5l0zyb3263mziilamjy8xc3h02q-steam-fhs/etc/", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 3
fstat(3, {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
brk(0xef3000)                           = 0xef3000
getdents64(3, 0xee3038 /* 21 entries */, 32768) = 608
getdents64(3, 0xee3038 /* 0 entries */, 32768) = 0
brk(0xee3000)                           = 0xee3000
close(3)                                = 0
brk(0xee4000)                           = 0xee4000
brk(0xee5000)                           = 0xee5000
openat(AT_FDCWD, "/", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 3
fstat(3, {st_mode=S_IFDIR|0755, st_size=4096, ...}) = 0
brk(0xef5000)                           = 0xef5000
getdents64(3, 0xee5038 /* 19 entries */, 32768) = 472
getdents64(3, 0xee5038 /* 0 entries */, 32768) = 0
brk(0xee5000)                           = 0xee5000
close(3)                                = 0
stat("/bin", {st_mode=S_IFDIR|0755, st_size=4096, ...}) = 0
brk(0xee6000)                           = 0xee6000
brk(0xee7000)                           = 0xee7000
brk(0xee8000)                           = 0xee8000
brk(0xee9000)                           = 0xee9000
brk(0xeea000)                           = 0xeea000
stat("/boot", {st_mode=S_IFDIR|0755, st_size=4096, ...}) = 0
stat("/dev", {st_mode=S_IFDIR|0755, st_size=4100, ...}) = 0
stat("/etc", {st_mode=S_IFDIR|0755, st_size=4096, ...}) = 0
brk(0xeeb000)                           = 0xeeb000
stat("/home", {st_mode=S_IFDIR|0755, st_size=4096, ...}) = 0
stat("/lost+found", {st_mode=S_IFDIR|0700, st_size=16384, ...}) = 0
stat("/media", {st_mode=S_IFDIR|0755, st_size=4096, ...}) = 0
stat("/nix", {st_mode=S_IFDIR|0755, st_size=4096, ...}) = 0
stat("/opt", {st_mode=S_IFDIR|0711, st_size=4096, ...}) = 0
stat("/proc", {st_mode=S_IFDIR|0555, st_size=0, ...}) = 0
brk(0xeec000)                           = 0xeec000
stat("/root", {st_mode=S_IFDIR|0700, st_size=4096, ...}) = 0
stat("/run", {st_mode=S_IFDIR|0755, st_size=720, ...}) = 0
stat("/srv", {st_mode=S_IFDIR|0755, st_size=4096, ...}) = 0
stat("/sys", {st_mode=S_IFDIR|0555, st_size=0, ...}) = 0
stat("/tmp", {st_mode=S_IFDIR|S_ISVTX|0777, st_size=40960, ...}) = 0
stat("/usr", {st_mode=S_IFDIR|0755, st_size=4096, ...}) = 0
stat("/var", {st_mode=S_IFDIR|0755, st_size=4096, ...}) = 0
brk(0xeed000)                           = 0xeed000
brk(0xeee000)                           = 0xeee000
rt_sigprocmask(SIG_BLOCK, NULL, [], 8)  = 0
rt_sigprocmask(SIG_BLOCK, NULL, [], 8)  = 0
pipe([3, 4])                            = 0
rt_sigprocmask(SIG_BLOCK, [CHLD], [], 8) = 0
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
rt_sigprocmask(SIG_BLOCK, [INT CHLD], [], 8) = 0
lseek(255, -18, SEEK_CUR)               = 2023
clone(child_stack=NULL, flags=CLONE_CHILD_CLEARTID|CLONE_CHILD_SETTID|SIGCHLD, child_tidptr=0x7f20747eea10) = 3797
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
rt_sigaction(SIGCHLD, {sa_handler=0x4464b0, sa_mask=[], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7f207482d3a0}, {sa_handler=0x4464b0, sa_mask=[], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7f207482d3a0}, 8) = 0
close(4)                                = 0
read(3, "/home/user\n", 128)          = 13
read(3, "", 128)                        = 0
--- SIGCHLD {si_signo=SIGCHLD, si_code=CLD_EXITED, si_pid=3797, si_uid=1000, si_status=0, si_utime=0, si_stime=0} ---
wait4(-1, [{WIFEXITED(s) && WEXITSTATUS(s) == 0}], WNOHANG, NULL) = 3797
wait4(-1, 0x7ffd765739d0, WNOHANG, NULL) = -1 ECHILD (No child processes)
rt_sigreturn({mask=[]})                 = 0
close(3)                                = 0
rt_sigprocmask(SIG_BLOCK, [CHLD], [], 8) = 0
rt_sigaction(SIGINT, {sa_handler=0x443a90, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f207482d3a0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f207482d3a0}, 8) = 0
rt_sigaction(SIGINT, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f207482d3a0}, {sa_handler=0x443a90, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f207482d3a0}, 8) = 0
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
brk(0xeef000)                           = 0xeef000
brk(0xef0000)                           = 0xef0000
brk(0xef1000)                           = 0xef1000
brk(0xef2000)                           = 0xef2000
brk(0xef4000)                           = 0xef4000
brk(0xef6000)                           = 0xef6000
brk(0xef4000)                           = 0xef4000
brk(0xef6000)                           = 0xef6000
brk(0xef4000)                           = 0xef4000
brk(0xef5000)                           = 0xef5000
brk(0xef6000)                           = 0xef6000
brk(0xef7000)                           = 0xef7000
read(255, "exec \"${cmd[@]}\"\n\n", 2041) = 18
brk(0xef9000)                           = 0xef9000
brk(0xefb000)                           = 0xefb000
brk(0xef9000)                           = 0xef9000
brk(0xefb000)                           = 0xefb000
brk(0xef9000)                           = 0xef9000
brk(0xefa000)                           = 0xefa000
rt_sigaction(SIGINT, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f207482d3a0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f207482d3a0}, 8) = 0
rt_sigaction(SIGQUIT, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f207482d3a0}, {sa_handler=SIG_IGN, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f207482d3a0}, 8) = 0
rt_sigaction(SIGCHLD, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7f207482d3a0}, {sa_handler=0x4464b0, sa_mask=[], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7f207482d3a0}, 8) = 0
execve("/nix/store/2s7ai753dqb04giqkn1vaqgyx2arjisq-bubblewrap-0.4.1/bin/bwrap", ["/nix/store/2s7ai753dqb04giqkn1va"..., "--dev-bind", "/dev", "/dev", "--proc", "/proc", "--chdir", "/home/user", "--unshare-user", "--unshare-uts", "--unshare-cgroup", "--die-with-parent", "--ro-bind", "/nix", "/nix", "--ro-bind-try", "/etc/static", "/etc/static", "--ro-bind-try", "/etc/passwd", "/etc/passwd", "--ro-bind-try", "/etc/group", "/etc/group", "--ro-bind-try", "/etc/shadow", "/etc/shadow", "--ro-bind-try", "/etc/hosts", "/etc/hosts", "--ro-bind-try", "/etc/resolv.conf", ...], 0xed9008 /* 66 vars */) = 0
brk(NULL)                               = 0x21b6000
access("/etc/ld-nix.so.preload", R_OK)  = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/ah4h9wpsz8yvrfnlk7ldm97q131b1di7-libcap-2.46-lib/lib/tls/haswell/x86_64/libcap.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/ah4h9wpsz8yvrfnlk7ldm97q131b1di7-libcap-2.46-lib/lib/tls/haswell/x86_64", 0x7ffc55ffbd80) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/ah4h9wpsz8yvrfnlk7ldm97q131b1di7-libcap-2.46-lib/lib/tls/haswell/libcap.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/ah4h9wpsz8yvrfnlk7ldm97q131b1di7-libcap-2.46-lib/lib/tls/haswell", 0x7ffc55ffbd80) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/ah4h9wpsz8yvrfnlk7ldm97q131b1di7-libcap-2.46-lib/lib/tls/x86_64/libcap.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/ah4h9wpsz8yvrfnlk7ldm97q131b1di7-libcap-2.46-lib/lib/tls/x86_64", 0x7ffc55ffbd80) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/ah4h9wpsz8yvrfnlk7ldm97q131b1di7-libcap-2.46-lib/lib/tls/libcap.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/ah4h9wpsz8yvrfnlk7ldm97q131b1di7-libcap-2.46-lib/lib/tls", 0x7ffc55ffbd80) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/ah4h9wpsz8yvrfnlk7ldm97q131b1di7-libcap-2.46-lib/lib/haswell/x86_64/libcap.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/ah4h9wpsz8yvrfnlk7ldm97q131b1di7-libcap-2.46-lib/lib/haswell/x86_64", 0x7ffc55ffbd80) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/ah4h9wpsz8yvrfnlk7ldm97q131b1di7-libcap-2.46-lib/lib/haswell/libcap.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/ah4h9wpsz8yvrfnlk7ldm97q131b1di7-libcap-2.46-lib/lib/haswell", 0x7ffc55ffbd80) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/ah4h9wpsz8yvrfnlk7ldm97q131b1di7-libcap-2.46-lib/lib/x86_64/libcap.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/ah4h9wpsz8yvrfnlk7ldm97q131b1di7-libcap-2.46-lib/lib/x86_64", 0x7ffc55ffbd80) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/ah4h9wpsz8yvrfnlk7ldm97q131b1di7-libcap-2.46-lib/lib/libcap.so.2", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\3203\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0444, st_size=43896, ...}) = 0
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f3aa6dbc000
mmap(NULL, 41016, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f3aa6db1000
mmap(0x7f3aa6db4000, 16384, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x3000) = 0x7f3aa6db4000
mmap(0x7f3aa6db8000, 8192, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x7000) = 0x7f3aa6db8000
mmap(0x7f3aa6dba000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x8000) = 0x7f3aa6dba000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/ah4h9wpsz8yvrfnlk7ldm97q131b1di7-libcap-2.46-lib/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35/lib/tls/haswell/x86_64/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35/lib/tls/haswell/x86_64", 0x7ffc55ffbd60) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35/lib/tls/haswell/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35/lib/tls/haswell", 0x7ffc55ffbd60) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35/lib/tls/x86_64/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35/lib/tls/x86_64", 0x7ffc55ffbd60) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35/lib/tls/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35/lib/tls", 0x7ffc55ffbd60) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35/lib/haswell/x86_64/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35/lib/haswell/x86_64", 0x7ffc55ffbd60) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35/lib/haswell/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35/lib/haswell", 0x7ffc55ffbd60) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35/lib/x86_64/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35/lib/x86_64", 0x7ffc55ffbd60) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\3\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0000\177\2\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=2076736, ...}) = 0
mmap(NULL, 1835568, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f3aa6bf0000
mprotect(0x7f3aa6c16000, 1642496, PROT_NONE) = 0
mmap(0x7f3aa6c16000, 1327104, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x26000) = 0x7f3aa6c16000
mmap(0x7f3aa6d5a000, 311296, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x16a000) = 0x7f3aa6d5a000
mmap(0x7f3aa6da7000, 24576, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1b6000) = 0x7f3aa6da7000
mmap(0x7f3aa6dad000, 12848, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7f3aa6dad000
close(3)                                = 0
mmap(NULL, 12288, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f3aa6bed000
arch_prctl(ARCH_SET_FS, 0x7f3aa6bed740) = 0
mprotect(0x7f3aa6da7000, 12288, PROT_READ) = 0
mprotect(0x7f3aa6dba000, 4096, PROT_READ) = 0
mprotect(0x40f000, 4096, PROT_READ)     = 0
mprotect(0x7f3aa6de8000, 4096, PROT_READ) = 0
prctl(PR_CAPBSET_READ, CAP_MAC_OVERRIDE) = 1
prctl(PR_CAPBSET_READ, 0x30 /* CAP_??? */) = -1 EINVAL (Invalid argument)
prctl(PR_CAPBSET_READ, 0x28 /* CAP_??? */) = -1 EINVAL (Invalid argument)
prctl(PR_CAPBSET_READ, CAP_BLOCK_SUSPEND) = 1
prctl(PR_CAPBSET_READ, CAP_PERFMON)     = -1 EINVAL (Invalid argument)
prctl(PR_CAPBSET_READ, CAP_AUDIT_READ)  = 1
getuid()                                = 1000
getgid()                                = 100
geteuid()                               = 1000
capget({version=_LINUX_CAPABILITY_VERSION_3, pid=0}, {effective=0, permitted=0, inheritable=0}) = 0
prctl(PR_SET_NO_NEW_PRIVS, 1, 0, 0, 0)  = 0
openat(AT_FDCWD, "/proc/sys/kernel/overflowuid", O_RDONLY|O_CLOEXEC) = 3
brk(NULL)                               = 0x21b6000
brk(0x21d7000)                          = 0x21d7000
read(3, "65534\n", 4079)                = 6
read(3, "", 4073)                       = 0
close(3)                                = 0
openat(AT_FDCWD, "/proc/sys/kernel/overflowgid", O_RDONLY|O_CLOEXEC) = 3
read(3, "65534\n", 4079)                = 6
read(3, "", 4073)                       = 0
close(3)                                = 0
ioctl(1, TCGETS, {B38400 opost isig icanon echo ...}) = 0
ioctl(1, TCGETS, {B38400 opost isig icanon echo ...}) = 0
fstat(1, {st_mode=S_IFCHR|0620, st_rdev=makedev(0x88, 0), ...}) = 0
readlink("/proc/self/fd/1", "/dev/pts/0", 4095) = 10
stat("/dev/pts/0", {st_mode=S_IFCHR|0620, st_rdev=makedev(0x88, 0), ...}) = 0
getuid()                                = 1000
openat(AT_FDCWD, "/proc", O_RDONLY|O_PATH) = 3
rt_sigprocmask(SIG_BLOCK, [CHLD], NULL, 8) = 0
wait4(-1, 0x7ffc55ffaa10, WNOHANG, NULL) = -1 ECHILD (No child processes)
stat("/proc/self/ns/cgroup", {st_mode=S_IFREG|0444, st_size=0, ...}) = 0
eventfd2(0, EFD_CLOEXEC)                = 4
clone(child_stack=NULL, flags=CLONE_NEWNS|CLONE_NEWCGROUP|CLONE_NEWUTS|CLONE_NEWUSER|SIGCHLD) = 3798
openat(3, "3798/ns", O_RDONLY|O_PATH)   = 5
newfstatat(5, "cgroup", {st_mode=S_IFREG|0444, st_size=0, ...}, 0) = 0
newfstatat(5, "mnt", {st_mode=S_IFREG|0444, st_size=0, ...}, 0) = 0
newfstatat(5, "uts", {st_mode=S_IFREG|0444, st_size=0, ...}, 0) = 0
close(5)                                = 0
capset({version=_LINUX_CAPABILITY_VERSION_3, pid=0}, {effective=0, permitted=0, inheritable=0}) = 0
prctl(PR_SET_DUMPABLE, SUID_DUMP_USER)  = 0
prctl(PR_SET_PDEATHSIG, SIGKILL)        = 0
write(4, "\1\0\0\0\0\0\0\0", 8)         = 8
close(4)                                = 0
openat(3, "self/fd", O_RDONLY|O_NOCTTY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 4
fstat(4, {st_mode=S_IFDIR|0500, st_size=0, ...}) = 0
fcntl(4, F_GETFL)                       = 0x18800 (flags O_RDONLY|O_NONBLOCK|O_LARGEFILE|O_DIRECTORY)
fcntl(4, F_SETFD, FD_CLOEXEC)           = 0
getdents64(4, 0x21b7e80 /* 7 entries */, 32768) = 168
close(3)                                = 0
getdents64(4, 0x21b7e80 /* 0 entries */, 32768) = 0
close(4)                                = 0
signalfd4(-1, [CHLD], 8, SFD_CLOEXEC|SFD_NONBLOCK) = 3
poll([{fd=3, events=POLLIN}], 1, -1)    = 1 ([{fd=3, revents=POLLIN}])
read(3, "\21\0\0\0\0\0\0\0\1\0\0\0\326\16\0\0\350\3\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., 128) = 128
wait4(-1, [{WIFEXITED(s) && WEXITSTATUS(s) == 0}], WNOHANG, NULL) = 3798
exit_group(0)                           = ?
+++ exited with 0 +++

```
