From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't startup epiphany: can't bind mount
Date: Wed, 05 May 2021 14:57:14 +0000
Message-ID: <121603.c832757231@nixpkgs.nixlore.dev>
In-Reply-To: <121603@nixpkgs.nixlore.dev>
References: <121603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121603#issuecomment-832757231
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for responding.
I think this is the relevant part from `strace`:
```
write(37, "[Application]\nname=org.gnome.Epi"..., 38) = 38
lseek(37, 0, SEEK_SET)                  = 0
fcntl(37, F_ADD_SEALS, F_SEAL_SEAL|F_SEAL_SHRINK|F_SEAL_GROW|F_SEAL_WRITE) = 0
seccomp(SECCOMP_SET_MODE_STRICT, 1, NULL) = -1 EINVAL (Invalid argument)
seccomp(SECCOMP_SET_MODE_FILTER, SECCOMP_FILTER_FLAG_TSYNC, NULL) = -1 EFAULT (Bad address)
seccomp(SECCOMP_SET_MODE_FILTER, SECCOMP_FILTER_FLAG_LOG, NULL) = -1 EFAULT (Bad address)
seccomp(SECCOMP_GET_ACTION_AVAIL, 0, [SECCOMP_RET_LOG]) = 0
seccomp(SECCOMP_GET_ACTION_AVAIL, 0, [SECCOMP_RET_KILL_PROCESS]) = 0
seccomp(SECCOMP_SET_MODE_FILTER, SECCOMP_FILTER_FLAG_SPEC_ALLOW, NULL) = -1 EFAULT (Bad address)
seccomp(SECCOMP_SET_MODE_FILTER, SECCOMP_FILTER_FLAG_NEW_LISTENER, NULL) = -1 EFAULT (Bad address)
seccomp(SECCOMP_GET_NOTIF_SIZES, 0, 0x7ffc75dcc282) = 0
seccomp(SECCOMP_SET_MODE_FILTER, SECCOMP_FILTER_FLAG_TSYNC_ESRCH, NULL) = -1 EFAULT (Bad address)
memfd_create("seccomp-bpf", 0)          = 38
write(38, " \0\0\0\4\0\0\0\25\0\0%>\0\0\300 \0\0\0\0\0\0\0005\0\0\1\0\0\0@"..., 320) = 320
lseek(38, 0, SEEK_SET)                  = 0
memfd_create("bwrap", MFD_ALLOW_SEALING) = 39
write(39, "--die-with-parent\0--unshare-pid\0"..., 2469) = 2469
lseek(39, 0, SEEK_SET)                  = 0
fcntl(39, F_ADD_SEALS, F_SEAL_SEAL|F_SEAL_SHRINK|F_SEAL_GROW|F_SEAL_WRITE) = 0
pipe2([40, 41], O_CLOEXEC)              = 0
clone(child_stack=NULL, flags=CLONE_CHILD_CLEARTID|CLONE_CHILD_SETTID|SIGCHLD, child_tidptr=0x7fc73b4074d0) = 164090
close(41)                               = 0
read(40, "", 8)                         = 0
close(40)                               = 0
wait4(164090, 0x2ba8184, WNOHANG, NULL) = 0
write(7, "\1\0\0\0\0\0\0\0", 8)         = 8
futex(0x1e7a400, FUTEX_WAKE_PRIVATE, 1) = 1
read(34, bwrap: Can't bind mount /oldroot/nix/store/sbrass790gpdc1vsazal8fyjz057l904-mesa-21.0.1-drivers/lib on /newroot/run/opengl-driver/lib: No such file or directory
0x7ffc75dcc77f, 1)             = ? ERESTARTSYS (To be restarted if SA_RESTART is set)
--- SIGCHLD {si_signo=SIGCHLD, si_code=CLD_EXITED, si_pid=164090, si_uid=1000, si_status=1, si_utime=0, si_stime=0} ---
write(7, "\1\0\0\0\0\0\0\0", 8)         = 8
rt_sigreturn({mask=[]})                 = 0
read(34, 
```
