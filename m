From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-canary: 0.0.140 -> 0.0.141
Date: Thu, 27 Oct 2022 01:42:38 +0000
Message-ID: <197994.c1292856285@nixpkgs.nixlore.dev>
In-Reply-To: <197994@nixpkgs.nixlore.dev>
References: <197994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197994#issuecomment-1292856285
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`strace -f` can be useful for debugging but the output isn't very friendly

there's this but that could have been happening before since we dont have chrome_crashpad_handler at that location
```
[pid 1182537] execve("/nix/store/cgn42klrqdz6qj3gbisgh9lcr5hnlr4h-discord-canary-0.0.141/opt/DiscordCanary/chrome_crashpad_handler", ["/nix/store/cgn42klrqdz6qj3gbisgh"..., "--monitor-self-annotation=ptype="..., "
--no-rate-limit", "--database=/home/artturin/review"..., "--url=https://sentry.io/api/1463"..., "--annotation=_companyName=Discor"..., "--annotation=_productName=Discor"..., "--annotation=_version=0.0.141", "--ann
otation=prod=Electron", "--annotation=ver=17.4.9", "--initial-client-fd=45", "--shared-client-connection"], 0x8e60032c800 /* 186 vars */) = -1 ENOENT (No such file or directory)
[pid 1182537] exit_group(127)           = ?
[pid 1182537] +++ exited with 127 +++
[pid 1182536] <... clone3 resumed>)     = 1182537
[pid 1182536] wait4(1182537, NULL, 0, NULL) = 1182537
[pid 1182536] munmap(0x7fac3516e000, 36864) = 0
[pid 1182536] rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
[pid 1182536] --- SIGCHLD {si_signo=SIGCHLD, si_code=CLD_EXITED, si_pid=1182537, si_uid=1000, si_status=127, si_utime=0, si_stime=0} ---
[pid 1182536] getpid()                  = 1182536
[pid 1182536] futex(0x5635cf123bb8, FUTEX_WAKE_PRIVATE, 2147483647) = 0
[pid 1182536] openat(AT_FDCWD, "/nix/store/g8d5bnh9mh1364x17mjyc731fsi9a61m-glibc-2.35-163/share/locale/locale.alias", O_RDONLY|O_CLOEXEC) = 3
[pid 1182536] newfstatat(3, "", {st_mode=S_IFREG|0444, st_size=2998, ...}, AT_EMPTY_PATH) = 0
[pid 1182536] read(3, "# Locale name alias data base.\n#"..., 3072) = 2998
[pid 1182536] read(3, "", 3072)         = 0
[pid 1182536] close(3)                  = 0
[pid 1182536] openat(AT_FDCWD, "/nix/store/g8d5bnh9mh1364x17mjyc731fsi9a61m-glibc-2.35-163/share/locale/en_US.UTF-8/LC_MESSAGES/libc.mo", O_RDONLY) = -1 ENOENT (No such file or directory)
[pid 1182536] openat(AT_FDCWD, "/nix/store/g8d5bnh9mh1364x17mjyc731fsi9a61m-glibc-2.35-163/share/locale/en_US.utf8/LC_MESSAGES/libc.mo", O_RDONLY) = -1 ENOENT (No such file or directory)
[pid 1182536] openat(AT_FDCWD, "/nix/store/g8d5bnh9mh1364x17mjyc731fsi9a61m-glibc-2.35-163/share/locale/en_US/LC_MESSAGES/libc.mo", O_RDONLY) = -1 ENOENT (No such file or directory)
[pid 1182536] openat(AT_FDCWD, "/nix/store/g8d5bnh9mh1364x17mjyc731fsi9a61m-glibc-2.35-163/share/locale/en.UTF-8/LC_MESSAGES/libc.mo", O_RDONLY) = -1 ENOENT (No such file or directory)
[pid 1182536] openat(AT_FDCWD, "/nix/store/g8d5bnh9mh1364x17mjyc731fsi9a61m-glibc-2.35-163/share/locale/en.utf8/LC_MESSAGES/libc.mo", O_RDONLY) = -1 ENOENT (No such file or directory)
[pid 1182536] openat(AT_FDCWD, "/nix/store/g8d5bnh9mh1364x17mjyc731fsi9a61m-glibc-2.35-163/share/locale/en/LC_MESSAGES/libc.mo", O_RDONLY) = -1 ENOENT (No such file or directory)
[pid 1182536] write(2, "[1182536:1027/043546.647542:FATA"..., 101[1182536:1027/043546.647542:FATAL:fork_and_spawn.cc(196)] posix_spawn: No such file or directory (2)
```
