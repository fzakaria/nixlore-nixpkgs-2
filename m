From: "svniemeijer" <svniemeijer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: invalid opcode in libtiledb.so.2.8
Date: Fri, 28 Jul 2023 10:58:52 +0000
Message-ID: <245400.c1655492168@nixpkgs.nixlore.dev>
In-Reply-To: <245400@nixpkgs.nixlore.dev>
References: <245400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245400#issuecomment-1655492168
X-GitHub-Login: svniemeijer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running gdb on gdalinfo gives:
```
$ gdb gdalinfo 
GNU gdb (GDB) 13.2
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
Reading symbols from gdalinfo...
(No debugging symbols found in gdalinfo)
(gdb) run
Starting program: /nix/store/n1qcqpr1hrxyjl7cxzhs0czgpsk7r7vi-profile/bin/gdalinfo 
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/1x4ijm9r1a88qk7zcmbbfza324gx1aac-glibc-2.37-8/lib/libthread_db.so.1".
[New Thread 0x7fffd7bff6c0 (LWP 315855)]

Thread 1 "gdalinfo" received signal SIGILL, Illegal instruction.
0x00007ffff307500f in _GLOBAL__sub_I_heap_profiler.cc () from /nix/store/a5nf0ad5nxibn676mnnh36igw29q6m7h-tiledb-2.8.3/lib/libtiledb.so.2.8
(gdb) bt
#0  0x00007ffff307500f in _GLOBAL__sub_I_heap_profiler.cc () from /nix/store/a5nf0ad5nxibn676mnnh36igw29q6m7h-tiledb-2.8.3/lib/libtiledb.so.2.8
#1  0x00007ffff7fcefae in call_init () from /nix/store/1x4ijm9r1a88qk7zcmbbfza324gx1aac-glibc-2.37-8/lib/ld-linux-x86-64.so.2
#2  0x00007ffff7fcf09c in _dl_init () from /nix/store/1x4ijm9r1a88qk7zcmbbfza324gx1aac-glibc-2.37-8/lib/ld-linux-x86-64.so.2
#3  0x00007ffff7fe4a70 in _dl_start_user () from /nix/store/1x4ijm9r1a88qk7zcmbbfza324gx1aac-glibc-2.37-8/lib/ld-linux-x86-64.so.2
#4  0x0000000000000001 in ?? ()
#5  0x00007fffffffd829 in ?? ()
#6  0x0000000000000000 in ?? ()
```
