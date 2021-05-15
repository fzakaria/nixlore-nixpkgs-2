From: "djahandarie" <djahandarie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cisco Webex Client for Linux
Date: Sat, 15 May 2021 16:02:27 +0000
Message-ID: <122744.c841684590@nixpkgs.nixlore.dev>
In-Reply-To: <122744@nixpkgs.nixlore.dev>
References: <122744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122744#issuecomment-841684590
X-GitHub-Login: djahandarie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Pacman99 Thanks for your work so far.
This certainly seems like a hard thing to package.

Pacman99's current attempt results (at least on my machine) in the binary just checking for this file thousands of times then eventually giving up and stopping:
```
...beginning excluded...
[pid 18220] close(5)                    = 0
[pid 18220] fstat(4, {st_mode=S_IFREG|0644, st_size=0, ...}) = 0
[pid 18220] stat("/etc/localtime", {st_mode=S_IFREG|0444, st_size=3536, ...}) = 0
[pid 18220] write(4, "2021-05-15 11:40:41 ACTION Calling the entry point.\n2021-05-15 11:40:41 ... BEFORE ENTRY POINT ...\n", 99) = 99
[pid 18220] close(4)                    = 0
[pid 18220] openat(AT_FDCWD, "/nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libspark-windows-desktop-ui.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 18220] openat(AT_FDCWD, "/nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libspark-windows-desktop-ui.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 18220] openat(AT_FDCWD, "/nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libspark-windows-desktop-ui.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 18220] openat(AT_FDCWD, "/nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libspark-windows-desktop-ui.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
...
...[thousands more]...
...
[pid 18220] openat(AT_FDCWD, "/nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libspark-windows-desktop-ui.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 18220] openat(AT_FDCWD, "/nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libspark-windows-desktop-ui.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 18220] --- SIGSEGV {si_signo=SIGSEGV, si_code=SEGV_MAPERR, si_addr=0x7ffc48e25fe8} ---
[pid 18220] +++ killed by SIGSEGV (core dumped) +++
<... clock_nanosleep resumed>{tv_sec=6, tv_nsec=99075199}) = ? ERESTART_RESTARTBLOCK (Interrupted by signal)
--- SIGCHLD {si_signo=SIGCHLD, si_code=CLD_DUMPED, si_pid=18220, si_uid=1000, si_status=SIGSEGV, si_utime=17, si_stime=107} ---
restart_syscall(<... resuming interrupted clock_nanosleep ...>) = 0
write(3, "2021-05-15T15:40:51.593Z Exiting launcher.\n", 43) = 43
brk(0x55dda6d83000)                     = 0x55dda6d83000
close(3)                                = 0
openat(AT_FDCWD, "/home/darius/.local/share/Webex/", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 3
fstat(3, {st_mode=S_IFDIR|0700, st_size=4096, ...}) = 0
close(3)                                = 0
openat(AT_FDCWD, "/home/darius/.local/share/Webex/hostLogs/", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 3
fstat(3, {st_mode=S_IFDIR|0700, st_size=4096, ...}) = 0
close(3)                                = 0
openat(AT_FDCWD, "/home/darius/.local/share/Webex/hostLogs/webexhost.txt", O_WRONLY|O_CREAT|O_APPEND, 0666) = 3
lseek(3, 0, SEEK_END)                   = 292
stat("/etc/localtime", {st_mode=S_IFREG|0444, st_size=3536, ...}) = 0
fstat(3, {st_mode=S_IFREG|0644, st_size=292, ...}) = 0
stat("/etc/localtime", {st_mode=S_IFREG|0444, st_size=3536, ...}) = 0
stat("/etc/localtime", {st_mode=S_IFREG|0444, st_size=3536, ...}) = 0
write(3, "2021-05-15 11:40:51 ... AFTER ENTRY POINT ...\n2021-05-15 11:40:51 ACTION Exited from the entry point.\n2021-05-15 11:40:51 Finished successfully, exiting.\n", 154) = 154
close(3)                                = 0
exit_group(0)                           = ?
+++ exited with 0 +++
```
with nothing of interest in the referenced webexhost.txt log file:
```
2021-05-15 11:40:41 Attempting to use VersionSelector from Launcher directory
2021-05-15 11:40:41 Failed to get VersionSelector from Launcher directory, using installed VersionSelector instead
2021-05-15 11:40:41 ACTION Calling the entry point.
2021-05-15 11:40:41 ... BEFORE ENTRY POINT ...
2021-05-15 11:40:51 ... AFTER ENTRY POINT ...
2021-05-15 11:40:51 ACTION Exited from the entry point.
2021-05-15 11:40:51 Finished successfully, exiting.
```
Since it seemed to be a SIGSEGV on the child process that made it stop, I loaded it into gdb:
```
#0  0x00007ffff7fee403 in __open_nocancel () from /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/ld-linux-x86-64.so.2
#1  0x00007ffff7fda34f in open_verify.constprop () from /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/ld-linux-x86-64.so.2
#2  0x00007ffff7fdaade in open_path () from /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/ld-linux-x86-64.so.2
#3  0x00007ffff7fdc1b1 in _dl_map_object () from /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/ld-linux-x86-64.so.2
#4  0x00007ffff7fe66a2 in dl_open_worker () from /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/ld-linux-x86-64.so.2
#5  0x00007ffff7f14b25 in _dl_catch_exception () from /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libc.so.6
#6  0x00007ffff7fe623a in _dl_open () from /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/ld-linux-x86-64.so.2
#7  0x00007ffff7fc7246 in dlopen_doit () from /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libdl.so.2
#8  0x00007ffff7f14b25 in _dl_catch_exception () from /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libc.so.6
#9  0x00007ffff7f14bbf in _dl_catch_error () from /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libc.so.6
#10 0x00007ffff7fc78f5 in _dlerror_run () from /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libdl.so.2
#11 0x00007ffff7fc72c6 in dlopen@@GLIBC_2.2.5 () from /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libdl.so.2
#12 0x00007ffff7be16dc in WebexEntryPoint () from /nix/store/wvj22k2c8bs3prfbgapij2aykmvm008f-webex-41.5.0.18815/opt/Webex/lib/libWebexAppLoader.so
#13 0x00007ffff7be16fb in WebexEntryPoint () from /nix/store/wvj22k2c8bs3prfbgapij2aykmvm008f-webex-41.5.0.18815/opt/Webex/lib/libWebexAppLoader.so
#14 0x00007ffff7be16fb in WebexEntryPoint () from /nix/store/wvj22k2c8bs3prfbgapij2aykmvm008f-webex-41.5.0.18815/opt/Webex/lib/libWebexAppLoader.so
#15 0x00007ffff7be16fb in WebexEntryPoint () from /nix/store/wvj22k2c8bs3prfbgapij2aykmvm008f-webex-41.5.0.18815/opt/Webex/lib/libWebexAppLoader.so
#16 0x00007ffff7be16fb in WebexEntryPoint () from /nix/store/wvj22k2c8bs3prfbgapij2aykmvm008f-webex-41.5.0.18815/opt/Webex/lib/libWebexAppLoader.so
#17 0x00007ffff7be16fb in WebexEntryPoint () from /nix/store/wvj22k2c8bs3prfbgapij2aykmvm008f-webex-41.5.0.18815/opt/Webex/lib/libWebexAppLoader.so
#18 0x00007ffff7be16fb in WebexEntryPoint () from /nix/store/wvj22k2c8bs3prfbgapij2aykmvm008f-webex-41.5.0.18815/opt/Webex/lib/libWebexAppLoader.so
[...thousands more...]
```
I guess it segfaulted due to infinite recursion (which is probably just retry logic when the startup fails).

The libspark file included in the deb, and the nix expression does seem to set up LD_LIBRARY_PATH to point to a directory which includes it:
```
(gdb) show environment LD_LIBRARY_PATH
LD_LIBRARY_PATH = /nix/store/wvj22k2c8bs3prfbgapij2aykmvm008f-webex-41.5.0.18815/opt/Webex/lib
```
```
$ ls -al /nix/store/wvj22k2c8bs3prfbgapij2aykmvm008f-webex-41.5.0.18815/opt/Webex/lib/libspark-windows-desktop-ui.so
-r--r--r-- 1 root root 179808592 Dec 31  1969 /nix/store/wvj22k2c8bs3prfbgapij2aykmvm008f-webex-41.5.0.18815/opt/Webex/lib/libspark-windows-desktop-ui.so
```
It's unclear to me why dlopen is only checking `/nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libspark-windows-desktop-ui.so` and not `/nix/store/wvj22k2c8bs3prfbgapij2aykmvm008f-webex-41.5.0.18815/opt/Webex/lib/libspark-windows-desktop-ui.so` even though LD_LIBRARY_PATH is set correctly.
