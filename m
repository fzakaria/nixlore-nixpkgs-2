From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetrd: init at 1.0.4
Date: Fri, 03 Dec 2021 21:03:03 +0000
Message-ID: <146795.c985825974@nixpkgs.nixlore.dev>
In-Reply-To: <146795@nixpkgs.nixlore.dev>
References: <146795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146795#issuecomment-985825974
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not able to run the software, I'm able to "build" the package, but then `result/opt/Tetrd/tetrd` segfaults.

No idea if it's related, but `strace` shows it trying (and failing) to connect to `127.0.0.1:6010`:
```
[pid 1183762] connect(46, {sa_family=AF_INET, sin_port=htons(6010), sin_addr=inet_addr("127.0.0.1")}, 16) = -1 ECONNREFUSED (Connection refused)
[pid 1183762] close(46)                 = 0
[pid 1183762] epoll_ctl(19, EPOLL_CTL_ADD, 32, {events=EPOLLIN, data={u32=32, u64=32}}) = 0
[pid 1183762] epoll_ctl(19, EPOLL_CTL_ADD, 34, {events=EPOLLIN, data={u32=34, u64=34}}) = 0
[pid 1183762] epoll_wait(19, [{events=EPOLLIN, data={u32=34, u64=34}}], 1024, 0) = 1
[pid 1183762] read(34, "\1\0\0\0\0\0\0\0", 1024) = 8
[pid 1183762] epoll_wait(19, [], 1024, 0) = 0
[pid 1183762] madvise(0x3463bb43d000, 8192, MADV_DONTNEED) = 0
[pid 1183762] --- SIGSEGV {si_signo=SIGSEGV, si_code=SEGV_MAPERR, si_addr=0xfffffffd542d36c5} ---
```
```
(gdb) bt
#0  __GI_raise (sig=sig@entry=6) at ../sysdeps/unix/sysv/linux/raise.c:49
#1  0x00007f8781287523 in __GI_abort () at abort.c:79
#2  0x00007f87812dd2e8 in __libc_message (action=action@entry=do_abort, fmt=fmt@entry=0x7f87813e6a7a "%s") at ../sysdeps/posix/libc_fatal.c:155
#3  0x00007f87812dd312 in __GI___libc_fatal (message=message@entry=0x7f8782a71000 "The futex facility returned an unexpected error code.\n") at ../sysdeps/posix/libc_fatal.c:164
#4  0x00007f8782a6d707 in futex_fatal_error () at ../sysdeps/nptl/futex-internal.h:87
#5  futex_wake (private=<optimized out>, processes_to_wake=1, futex_word=<optimized out>) at ../sysdeps/nptl/futex-internal.h:225
#6  __new_sem_post (sem=<optimized out>) at sem_post.c:57
#7  0x00005585afe28c70 in uv_sem_post ()
#8  0x00005585aa3a4bd7 in ?? ()
#9  0x000014476af5e000 in ?? ()
#10 0x000014476afb8460 in ?? ()
#11 0x00007ffcb2fa2440 in ?? ()
#12 0x00005585aa3a6b4e in ?? ()
#13 0x00005585aff46898 in ?? ()
#14 0x000014476b06f2b0 in ?? ()
#15 0x00007ffcb2fa2470 in ?? ()
#16 0x00005585aa328e39 in ?? ()
#17 0x000014476afb8460 in ?? ()
#18 0xaaaaaaaaaaaaaaaa in ?? ()
#19 0x0000000000000000 in ?? ()
```
But if `tetrd` is working for you, here's a few ideas to fix your service:
- You may need `MountAPIVFS=true` to create `/run` in the `RootDirectory=`
- Be sure that `PrivateMounts=false` to reach the actual content of `/run/tetrd` from the host mount namespace. (If you can put the socket in `/tmp` or `/var/tmp`, there is an other way using a socket activated service running `systemd-socket-proxyd` with `JoinNamespaceOf="tetrd.service"` and `PrivateTmp=true`, but this is definitively too advanced at this point)
- You can manually enter the namespaces of a running service with: `nsenter -a -t "$(systemctl show --property MainPID --value tetrd.service)"`
- If `tetrd` uses those `route` and `ifconfig` to change the network configuration, you'll have to add some privileges (eg. `CAP_NET_ADMIN`).

Good luck.
