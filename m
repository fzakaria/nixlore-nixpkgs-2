From: "terrorbyte" <terrorbyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flameshot segfaults when invoked through global shortcut in KDE
Date: Fri, 30 Jun 2023 21:04:09 +0000
Message-ID: <183730.c1615194371@nixpkgs.nixlore.dev>
In-Reply-To: <183730@nixpkgs.nixlore.dev>
References: <183730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183730#issuecomment-1615194371
X-GitHub-Login: terrorbyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also running into this on dwm, it doesn't seem to only effect a single wm. Here's a little bit more info from gdb and my backtrace from `flameshot gui`:
```
$ gdb flameshot
GNU gdb (GDB) 13.1
Copyright (C) 2023 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.
Type "show copying" and "show warranty" for details.
This GDB was configured as "x86_64-unknown-linux-gnu".
Type "show configuration" for configuration details.
For bug reporting instructions, please see:
<https://www.gnu.org/software/gdb/bugs/>.
Find the GDB manual and other documentation resources online at:
    <http://www.gnu.org/software/gdb/documentation/>.

For help, type "help".
Type "apropos word" to search for commands related to "word"...
Reading symbols from flameshot...
(No debugging symbols found in flameshot)
(gdb) start gui
Temporary breakpoint 1 at 0x4010b0
Starting program: /nix/store/4g9zczy1g9pfnmwc8p48paymh8q6ykb7-profile/bin/flameshot gui
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/dg8mpqqykmw9c7l0bgzzb5znkymlbfjw-glibc-2.37-8/lib/libthread_db.so.1".

Temporary breakpoint 1, 0x00000000004010b0 in main ()
(gdb) continue
Continuing.
process 1149417 is executing new program: /nix/store/61zn2yz9162wnmdcg7mwkvxnqz1widhn-flameshot-12.1.0/bin/.flameshot-wrapped
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/dg8mpqqykmw9c7l0bgzzb5znkymlbfjw-glibc-2.37-8/lib/libthread_db.so.1".
[New Thread 0x7fffe57526c0 (LWP 1149507)]
[New Thread 0x7fffe4f516c0 (LWP 1149508)]
[New Thread 0x7fffdf9876c0 (LWP 1149509)]
[Thread 0x7fffdf9876c0 (LWP 1149509) exited]
[New Thread 0x7fffdf9876c0 (LWP 1149510)]
[New Thread 0x7fffdf12e6c0 (LWP 1149511)]
[Thread 0x7fffdf9876c0 (LWP 1149510) exited]
[Thread 0x7fffdf12e6c0 (LWP 1149511) exited]
[New Thread 0x7fffdf12e6c0 (LWP 1149512)]
[New Thread 0x7fffdf9876c0 (LWP 1149513)]
[Thread 0x7fffdf12e6c0 (LWP 1149512) exited]
[Thread 0x7fffdf9876c0 (LWP 1149513) exited]
[Thread 0x7fffe57526c0 (LWP 1149507) exited]

Thread 1 ".flameshot-wrap" received signal SIGSEGV, Segmentation fault.
0x00007ffff6d1b39b in QCoreApplicationPrivate::sendThroughApplicationEventFilters(QObject*, QEvent*) () from /nix/store/cqyd8jhw3kipp2i6rgg38x64s9pvnplm-qtbase-5.15.9/lib/libQt5Core.so.5
(gdb) bt
#0  0x00007ffff6d1b39b in QCoreApplicationPrivate::sendThroughApplicationEventFilters(QObject*, QEvent*) () from /nix/store/cqyd8jhw3kipp2i6rgg38x64s9pvnplm-qtbase-5.15.9/lib/libQt5Core.so.5
#1  0x00007ffff77e3038 in QApplicationPrivate::notify_helper(QObject*, QEvent*) () from /nix/store/cqyd8jhw3kipp2i6rgg38x64s9pvnplm-qtbase-5.15.9/lib/libQt5Widgets.so.5
#2  0x00007ffff6d1b748 in QCoreApplication::notifyInternal2(QObject*, QEvent*) () from /nix/store/cqyd8jhw3kipp2i6rgg38x64s9pvnplm-qtbase-5.15.9/lib/libQt5Core.so.5
#3  0x00007ffff6d51367 in QObjectPrivate::setParent_helper(QObject*) () from /nix/store/cqyd8jhw3kipp2i6rgg38x64s9pvnplm-qtbase-5.15.9/lib/libQt5Core.so.5
#4  0x00007ffff6d518e3 in QObject::~QObject() () from /nix/store/cqyd8jhw3kipp2i6rgg38x64s9pvnplm-qtbase-5.15.9/lib/libQt5Core.so.5
#5  0x00007ffff6c8619c in QInotifyFileSystemWatcherEngine::~QInotifyFileSystemWatcherEngine() () from /nix/store/cqyd8jhw3kipp2i6rgg38x64s9pvnplm-qtbase-5.15.9/lib/libQt5Core.so.5
#6  0x00007ffff6c86239 in QInotifyFileSystemWatcherEngine::~QInotifyFileSystemWatcherEngine() () from /nix/store/cqyd8jhw3kipp2i6rgg38x64s9pvnplm-qtbase-5.15.9/lib/libQt5Core.so.5
#7  0x00007ffff6d45898 in QObjectPrivate::deleteChildren() () from /nix/store/cqyd8jhw3kipp2i6rgg38x64s9pvnplm-qtbase-5.15.9/lib/libQt5Core.so.5
#8  0x00007ffff6d518b4 in QObject::~QObject() () from /nix/store/cqyd8jhw3kipp2i6rgg38x64s9pvnplm-qtbase-5.15.9/lib/libQt5Core.so.5
#9  0x00007ffff6c80009 in QFileSystemWatcher::~QFileSystemWatcher() () from /nix/store/cqyd8jhw3kipp2i6rgg38x64s9pvnplm-qtbase-5.15.9/lib/libQt5Core.so.5
#10 0x00000000004a1d97 in QSharedPointer<QFileSystemWatcher>::~QSharedPointer() ()
#11 0x00007ffff657e285 in __run_exit_handlers () from /nix/store/dg8mpqqykmw9c7l0bgzzb5znkymlbfjw-glibc-2.37-8/lib/libc.so.6
#12 0x00007ffff657e3be in exit () from /nix/store/dg8mpqqykmw9c7l0bgzzb5znkymlbfjw-glibc-2.37-8/lib/libc.so.6
#13 0x00007ffff6566ad5 in __libc_start_call_main () from /nix/store/dg8mpqqykmw9c7l0bgzzb5znkymlbfjw-glibc-2.37-8/lib/libc.so.6
#14 0x00007ffff6566b89 in __libc_start_main_impl () from /nix/store/dg8mpqqykmw9c7l0bgzzb5znkymlbfjw-glibc-2.37-8/lib/libc.so.6
#15 0x0000000000459f45 in _start ()
```
Also `strace` tail that doesn't give us much more:
```
$ strace /nix/store/0yiqqyqk825p047nxqdl7fqxnk0vjk7h-flameshot-12.1.0/bin/flameshot gui
...
semtimedop(46, [{sem_num=0, sem_op=-1, sem_flg=SEM_UNDO}], 1, NULL) = 0
shmdt(0x7ff35d37c000)                   = 0
shmget(0x513905d3, 0, 0400)             = 426023
shmctl(426023, IPC_STAT, {shm_perm={uid=1000, gid=100, mode=0600, key=1362691539, cuid=1000, cgid=100}, shm_segsz=1, shm_cpid=1204271, shm_lpid=1204271, shm_nattch=0, shm_atime=1688157337, shm_dtime=1688157341, shm_ctime=1688157337}) = 0
shmctl(426023, IPC_RMID, 0x7ffe318925d0) = 0
unlink("/run/user/1000/qipc_sharedmemory_orgflameshotFlameshotv140bcbfadc6afe345cab20772000e53a00a911e7") = 0
semtimedop(46, [{sem_num=0, sem_op=1, sem_flg=SEM_UNDO}], 1, NULL) = 0
unlink("/run/user/1000/qipc_systemsem_orgflameshotFlameshotv140bcbfadc6afe345cab20772000e53a00a911e7") = 0
semctl(46, 0, IPC_RMID, NULL)           = 0
munmap(0x7ff35e54e000, 213256)          = 0
munmap(0x7ff35f2a0000, 332496)          = 0
write(4, "\1\0\0\0\0\0\0\0", 8)         = 8
futex(0x1013f48, FUTEX_WAKE_PRIVATE, 1) = 1
write(3, "\1\0\0\0\0\0\0\0", 8)         = 8
inotify_rm_watch(9, 1)                  = 0
close(9)                                = 0
--- SIGSEGV {si_signo=SIGSEGV, si_code=SEGV_MAPERR, si_addr=0x7ff35e580b00} ---
+++ killed by SIGSEGV (core dumped) +++
Segmentation fault (core dumped)
```
This looks like the inotify watcher bug being reentrant on upstream flameshot related potentially to https://github.com/flameshot-org/flameshot/issues/2964 I'll spend more time on this in the coming week.

For funsies I built flameshot from master  and I am still seeing the issue.
