From: "esclear" <esclear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Scanning with utsushi results in SIGPIPE after upgrade to 22.05
Date: Thu, 16 Jun 2022 17:52:22 +0000
Message-ID: <177572.c1157966734@nixpkgs.nixlore.dev>
In-Reply-To: <177572@nixpkgs.nixlore.dev>
References: <177572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177572#issuecomment-1157966734
X-GitHub-Login: esclear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to debug this further by scanning with `SANE_DEBUG_DLL=255 scanimage --verbose -d 'utsushi:esci:usb:path'`, I got the following lines of output:
```
[…]
[17:51:46.699747] [dll] sane_get_option_descriptor(handle=0x20344a0,option=28)
[17:51:46.699752] [dll] sane_get_option_descriptor(handle=0x20344a0,option=29)
[17:51:46.699757] [dll] sane_get_option_descriptor(handle=0x20344a0,option=30)
[17:51:46.699761] [dll] sane_get_option_descriptor(handle=0x20344a0,option=31)
[17:51:46.699766] [dll] sane_control_option(handle=0x20344a0,option=9,action=0,value=0x40d360,info=(nil))
[17:51:46.699772] [dll] sane_control_option(handle=0x20344a0,option=11,action=0,value=0x7fffc26ad9c4,info=(nil))
[17:51:46.699777] [dll] sane_control_option(handle=0x20344a0,option=10,action=0,value=0x40d364,info=(nil))
[17:51:46.699782] [dll] sane_control_option(handle=0x20344a0,option=12,action=0,value=0x7fffc26ad9c4,info=(nil))
[17:51:46.699794] [dll] sane_start(handle=0x20344a0)
[17:51:49.539757] [dll] sane_get_parameters(handle=0x20344a0,params=0x7fffc26adb20)
scanimage: scanning image of size 424x774 pixels at 24 bits/pixel
scanimage: acquiring RGB frame
[17:51:49.539839] [dll] sane_read(handle=0x20344a0,data=0x2289810,maxlen=32768,lenp=0x7fffc26adaf4)
scanimage: received signal 13
scanimage: trying to stop scanner
[17:51:49.541801] [dll] sane_cancel(handle=0x20344a0)
scanimage: min/max graylevel value = 255/0
scanimage: sane_read: Operation was canceled
[17:51:49.542653] [dll] sane_cancel(handle=0x20344a0)
[17:51:49.542680] [dll] sane_close(handle=0x20344a0)
[17:51:51.081057] [dll] sane_exit: exiting
[17:51:51.081112] [dll] sane_exit: calling backend `utsushi's exit function
[17:51:51.081158] [dll] sane_exit: finished
```
The line `received signal 13` (`SIGPIPE`) looked suspicious to me.

I attempted to narrow this down further using strace:
```strace
statx(AT_FDCWD, "/nix/store/3wv5klknky16lh5ygq1d9k3bkcq96a28-imagescan-3.65.0/share/utsushi/drivers/esci/DS-530.dat", AT_STATX_SYNC_AS_STAT|AT_NO_AUTOMOUNT, STATX_TYPE|STATX_MODE, {stx_mask=STATX_BASIC_STATS|STATX_MNT_ID, stx_attributes=0, stx_mode=S_IFREG|0444, stx_size=1872, ...}) = 0
statx(AT_FDCWD, "/nix/store/3wv5klknky16lh5ygq1d9k3bkcq96a28-imagescan-3.65.0/share/utsushi/drivers/esci/DS-530.dat", AT_STATX_SYNC_AS_STAT|AT_NO_AUTOMOUNT, STATX_TYPE|STATX_MODE, {stx_mask=STATX_BASIC_STATS|STATX_MNT_ID, stx_attributes=0, stx_mode=S_IFREG|0444, stx_size=1872, ...}) = 0
openat(AT_FDCWD, "/nix/store/3wv5klknky16lh5ygq1d9k3bkcq96a28-imagescan-3.65.0/share/utsushi/drivers/esci/DS-530.dat", O_RDONLY) = 10
read(10, "INFOx0000128#ADFTYPEFEED#ADFDPLX"..., 8191) = 1872
read(10, "", 8191)                      = 0
close(10)                               = 0
statx(AT_FDCWD, "/nix/store/3wv5klknky16lh5ygq1d9k3bkcq96a28-imagescan-3.65.0/libexec/utsushi/get-text-orientation", AT_STATX_SYNC_AS_STAT|AT_NO_AUTOMOUNT, STATX_TYPE|STATX_MODE, {stx_mask=STATX_BASIC_STATS|STATX_MNT_ID, stx_attributes=0, stx_mode=S_IFREG|0555, stx_size=2449, ...}) = 0
pipe2([10, 11], O_CLOEXEC)              = 0
prlimit64(0, RLIMIT_NOFILE, NULL, {rlim_cur=1024, rlim_max=512*1024}) = 0
prlimit64(0, RLIMIT_NOFILE, NULL, {rlim_cur=1024, rlim_max=512*1024}) = 0
mmap(NULL, 36864, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS|MAP_STACK, -1, 0) = 0x7f201b725000
rt_sigprocmask(SIG_BLOCK, ~[], [], 8)   = 0
clone3({flags=CLONE_VM|CLONE_VFORK, exit_signal=SIGCHLD, stack=0x7f201b725000, stack_size=0x9000}, 88) = 1126126
munmap(0x7f201b725000, 36864)           = 0
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
close(11)                               = 0
fcntl(10, F_SETFD, 0)                   = 0
newfstatat(10, "", {st_mode=S_IFIFO|0600, st_size=0, ...}, AT_EMPTY_PATH) = 0
read(10, "4.1.1\n", 4096)               = 6
close(10)                               = 0
wait4(1126126, [{WIFEXITED(s) && WEXITSTATUS(s) == 0}], 0, NULL) = 1126126
--- SIGCHLD {si_signo=SIGCHLD, si_code=CLD_EXITED, si_pid=1126126, si_uid=1000, si_status=0, si_utime=0, si_stime=0} ---
pipe2([10, 11], O_CLOEXEC)              = 0
prlimit64(0, RLIMIT_NOFILE, NULL, {rlim_cur=1024, rlim_max=512*1024}) = 0
prlimit64(0, RLIMIT_NOFILE, NULL, {rlim_cur=1024, rlim_max=512*1024}) = 0
mmap(NULL, 36864, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS|MAP_STACK, -1, 0) = 0x7f201b725000
rt_sigprocmask(SIG_BLOCK, ~[], [], 8)   = 0
clone3({flags=CLONE_VM|CLONE_VFORK, exit_signal=SIGCHLD, stack=0x7f201b725000, stack_size=0x9000}, 88) = 1126129
munmap(0x7f201b725000, 36864)           = 0
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
close(11)                               = 0
fcntl(10, F_SETFD, 0)                   = 0
newfstatat(10, "", {st_mode=S_IFIFO|0600, st_size=0, ...}, AT_EMPTY_PATH) = 0
read(10, "osd\n", 4096)                 = 4
close(10)                               = 0
wait4(1126129, [{WIFEXITED(s) && WEXITSTATUS(s) == 0}], 0, NULL) = 1126129
--- SIGCHLD {si_signo=SIGCHLD, si_code=CLD_EXITED, si_pid=1126129, si_uid=1000, si_status=0, si_utime=0, si_stime=0} ---
access("/nix/store/3wv5klknky16lh5ygq1d9k3bkcq96a28-imagescan-3.65.0/libexec/utsushi/ocr-engine-getrotate", X_OK) = -1 ENOENT (No such file or directory)
access("/nix/store/3wv5klknky16lh5ygq1d9k3bkcq96a28-imagescan-3.65.0/libexec/utsushi/ocr-engine-getrotate", X_OK) = -1 ENOENT (No such file or directory)
rt_sigaction(SIGHUP, {sa_handler=0x407bc0, sa_mask=[HUP], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7f201bea00e0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=0}, 8) = 0
rt_sigaction(SIGPIPE, {sa_handler=0x407bc0, sa_mask=[PIPE], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7f201bea00e0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=0}, 8) = 0
rt_sigaction(SIGINT, {sa_handler=0x407bc0, sa_mask=[INT], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7f201bea00e0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=0}, 8) = 0
rt_sigaction(SIGTERM, {sa_handler=0x407bc0, sa_mask=[TERM], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7f201bea00e0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=0}, 8) = 0
ioctl(1, TCGETS, 0x7ffe86d7eab0)        = -1 ENOTTY (Inappropriate ioctl for device)
statx(AT_FDCWD, "/nix/store/3wv5klknky16lh5ygq1d9k3bkcq96a28-imagescan-3.65.0/libexec/utsushi/get-text-orientation", AT_STATX_SYNC_AS_STAT|AT_NO_AUTOMOUNT, STATX_TYPE|STATX_MODE, {stx_mask=STATX_BASIC_STATS|STATX_MNT_ID, stx_attributes=0, stx_mode=S_IFREG|0555, stx_size=2449, ...}) = 0
mmap(NULL, 8392704, PROT_NONE, MAP_PRIVATE|MAP_ANONYMOUS|MAP_STACK, -1, 0) = 0x7f200c7fe000
mprotect(0x7f200c7ff000, 8388608, PROT_READ|PROT_WRITE) = 0
rt_sigprocmask(SIG_BLOCK, ~[], [], 8)   = 0
clone3({flags=CLONE_VM|CLONE_FS|CLONE_FILES|CLONE_SIGHAND|CLONE_THREAD|CLONE_SYSVSEM|CLONE_SETTLS|CLONE_PARENT_SETTID|CLONE_CHILD_CLEARTID, child_tid=0x7f200cffe910, parent_tid=0x7f200cffe910, exit_signal=0, stack=0x7f200c7fe000, stack_size=0x7fff00, tls=0x7f200cffe640} => {parent_tid=[1126132]}, 88) = 1126132
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
mmap(NULL, 8392704, PROT_NONE, MAP_PRIVATE|MAP_ANONYMOUS|MAP_STACK, -1, 0) = 0x7f20077ff000
mprotect(0x7f2007800000, 8388608, PROT_READ|PROT_WRITE) = 0
rt_sigprocmask(SIG_BLOCK, ~[], [], 8)   = 0
clone3({flags=CLONE_VM|CLONE_FS|CLONE_FILES|CLONE_SIGHAND|CLONE_THREAD|CLONE_SYSVSEM|CLONE_SETTLS|CLONE_PARENT_SETTID|CLONE_CHILD_CLEARTID, child_tid=0x7f2007fff910, parent_tid=0x7f2007fff910, exit_signal=0, stack=0x7f20077ff000, stack_size=0x7fff00, tls=0x7f2007fff640} => {parent_tid=[1126133]}, 88) = 1126133
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
futex(0x15228a0, FUTEX_WAIT_BITSET_PRIVATE|FUTEX_CLOCK_REALTIME, 0, NULL, FUTEX_BITSET_MATCH_ANY) = 0
futex(0x1522850, FUTEX_WAKE_PRIVATE, 1) = 0
futex(0x15228a4, FUTEX_WAIT_BITSET_PRIVATE|FUTEX_CLOCK_REALTIME, 0, NULL, FUTEX_BITSET_MATCH_ANY) = 0
futex(0x1522850, FUTEX_WAKE_PRIVATE, 1) = 0
```
Interestingly, this refers to a file called `ocr-engine-getrotate`, that supposedly should exist in the `imagescan` / `utsushi`package's `libexec/utsushi` directory, but doesn't as the strace indicates.

The only reference to this that I could find is in the [`get-text-orientation` filter](https://gitlab.com/utsushi/utsushi/-/blob/master/filters/get-text-orientation).
If not provided with a different engine as a command line parameter, it should just use tesseract.

This in turn led me to [reorient.cpp](https://gitlab.com/utsushi/utsushi/-/blob/master/filters/reorient.cpp) in the utsushi codebase, which calls the `get-text-orientation` filter.
I stopped my investigation there for now.

Maybe @wucke13 can give more context, as they came up in many of my searches regarding this.
