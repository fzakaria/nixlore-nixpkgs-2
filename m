From: "cebaa" <cebaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: citrix_workspace issues
Date: Tue, 23 Jun 2020 23:02:45 +0000
Message-ID: <89806.c648471945@nixpkgs.nixlore.dev>
In-Reply-To: <89806@nixpkgs.nixlore.dev>
References: <89806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89806#issuecomment-648471945
X-GitHub-Login: cebaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> First of all thanks a lot for your patience and the detailed information you provided!

Hey, I should be thanking you! :)

> You may want to try out citrix_workspace_19_10_0 out then.

This version is slightly worse:
```
[cebaa@ws07:~]$ gdb /nix/store/wcdzmdcc0aw8pq222wbixbw9j7wvw2yz-citrix-workspace-19.10.0.15/opt/citrix-icaclient/.selfservice-wrapped 
GNU gdb (GDB) 8.3.1
Copyright (C) 2019 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.
Type "show copying" and "show warranty" for details.
This GDB was configured as "x86_64-unknown-linux-gnu".
Type "show configuration" for configuration details.
For bug reporting instructions, please see:
<http://www.gnu.org/software/gdb/bugs/>.
Find the GDB manual and other documentation resources online at:
    <http://www.gnu.org/software/gdb/documentation/>.

For help, type "help".
Type "apropos word" to search for commands related to "word"...
Reading symbols from /nix/store/wcdzmdcc0aw8pq222wbixbw9j7wvw2yz-citrix-workspace-19.10.0.15/opt/citrix-icaclient/.selfservice-wrapped...

warning: Loadable section ".dynstr" outside of ELF segments
(No debugging symbols found in /nix/store/wcdzmdcc0aw8pq222wbixbw9j7wvw2yz-citrix-workspace-19.10.0.15/opt/citrix-icaclient/.selfservice-wrapped)
(gdb) run
Starting program: /nix/store/wcdzmdcc0aw8pq222wbixbw9j7wvw2yz-citrix-workspace-19.10.0.15/opt/citrix-icaclient/.selfservice-wrapped 
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/xg6ilb9g9zhi2zg1dpi4zcp288rhnvns-glibc-2.30/lib/libthread_db.so.1".
warning: File "/nix/store/7w0ixsxzv2y3d6h59cm8vck26988m61g-gcc-9.3.0-lib/lib/libstdc++.so.6.0.28-gdb.py" auto-loading has been declined by your `auto-load safe-path' set to "$debugdir:$datadir/auto-load:/nix/store/danv012gh0aakh8xnk2b35vahklz72mk-gcc-9.2.0-lib".
To enable execution of this file add
	add-auto-load-safe-path /nix/store/7w0ixsxzv2y3d6h59cm8vck26988m61g-gcc-9.3.0-lib/lib/libstdc++.so.6.0.28-gdb.py
line to your configuration file "/home/cebaa/.gdbinit".
To completely disable this security protection add
	set auto-load safe-path /
line to your configuration file "/home/cebaa/.gdbinit".
For more information about this security protection see the
"Auto-loading safe path" section in the GDB manual.  E.g., run from the shell:
	info "(gdb)Auto-loading safe path"
[New Thread 0x7fffee569700 (LWP 28520)]
[Detaching after vfork from child process 28521]
[Detaching after fork from child process 28522]
[Detaching after fork from child process 28523]
[New Thread 0x7fffedae9700 (LWP 28524)]
[New Thread 0x7fffed2e8700 (LWP 28525)]
[New Thread 0x7fffeca9d700 (LWP 28526)]
[New Thread 0x7fffdae7f700 (LWP 28527)]
[New Thread 0x7fffd9eff700 (LWP 28528)]
[New Thread 0x7fffd96fe700 (LWP 28529)]
[New Thread 0x7fffd8efd700 (LWP 28530)]
[Detaching after fork from child process 28531]
[Detaching after fork from child process 28532]

(.selfservice-wrapped:28516): GLib-CRITICAL **: 18:27:37.234: g_variant_new_string: assertion 'g_utf8_validate (string, -1, NULL)' failed
[New Thread 0x7fff8bffd700 (LWP 28533)]
[New Thread 0x7fff8b7fc700 (LWP 28534)]
[New Thread 0x7fff8affb700 (LWP 28535)]
[New Thread 0x7fff8a7fa700 (LWP 28536)]
[New Thread 0x7fff89ff9700 (LWP 28559)]
[New Thread 0x7fff897f8700 (LWP 28560)]
client_fd not initialized yet, exiting
: Resource temporarily unavailable

Thread 15 ".selfservice-wr" received signal SIGSEGV, Segmentation fault.
[Switching to Thread 0x7fff897f8700 (LWP 28560)]
0x00007ffff1deea63 in __memmove_sse2_unaligned_erms () from /nix/store/c2rlh7xa8fcgg7qz8pl76ipvvb172c6k-glibc-2.30/lib/libc.so.6
(gdb) where
#0  0x00007ffff1deea63 in __memmove_sse2_unaligned_erms () from /nix/store/c2rlh7xa8fcgg7qz8pl76ipvvb172c6k-glibc-2.30/lib/libc.so.6
#1  0x00007ffff3724f40 in std::string::append(std::string const&) () from /nix/store/4s2bz94rpd874wqxx3mrngdhr1rdj90q-webkitgtk-2.28.2/lib/libjavascriptcoregtk-4.0.so.18
#2  0x00000000004b3dd9 in ?? ()
#3  0x00007ffff7e4aedd in start_thread () from /nix/store/c2rlh7xa8fcgg7qz8pl76ipvvb172c6k-glibc-2.30/lib/libpthread.so.0
#4  0x00007ffff1e43acf in clone () from /nix/store/c2rlh7xa8fcgg7qz8pl76ipvvb172c6k-glibc-2.30/lib/libc.so.6
(gdb) 
```
When run out of gdb, this is printed:
```
(.selfservice-wrapped:28516): GLib-CRITICAL **: 18:27:37.234: g_variant_new_string: assertion 'g_utf8_validate (string, -1, NULL)' failed
client_fd not initialized yet, exiting
: Resource temporarily unavailable
```
and then it segfaults as per above. It doesn't even get to the GUI spinning part like 20.04 (though it briefly shows the GUI).

For some reason, clearing out `~/.ICAClient` makes a difference the first time: it behaves like 20.04, i.e. it displays only the GLib error and the GUI just spins. On each subsequent start, it behaves as above.

`configmgr`, `conncenter` and `storebrowse` from this version work fine, so again it's only `selfservice` that seems to be the issue.

Note also that `.selfservice_old-wrapped` won't start due to:
```
selfservice is unable to find a compatible webkit library and will now exit.
Please install libwebkitgtk-1.0 and restart selfservice.
```
In 20.04 it was starting and behaving the same as `.selfservice-wrapped`.

> While you're at it, can you please check which version of OpenSSL is used (i.e. 1.0.2 or 1.1) for Citrix on XUbuntu?
```
OpenSSL 1.1.1c  May 28 2019
```
Well that's old...
