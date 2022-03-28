From: "ramirez7" <ramirez7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sfxr and sfxr-qt segfault when the gui is run
Date: Mon, 28 Mar 2022 02:51:13 +0000
Message-ID: <165010.c1080124758@nixpkgs.nixlore.dev>
In-Reply-To: <165010@nixpkgs.nixlore.dev>
References: <165010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165010#issuecomment-1080124758
X-GitHub-Login: ramirez7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sfxr` still segfaults for me. I tried to debug it with `gdb` with [`enableDebugging`](http://rski.github.io/2021/09/05/nix-debugging.html), but when I ran it that way, it just hangs:
```
$ gdb --args bash ./sfxr-debuggable/bin/sfxr 
GNU gdb (GDB) 11.1
Copyright (C) 2021 Free Software Foundation, Inc.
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
Reading symbols from bash...
(No debugging symbols found in bash)
(gdb) run
Starting program: /nix/store/kk9njdamrzm05h0wywpxl718rvqy3jwq-bash-interactive-5.1-p8/bin/bash ./sfxr-debuggable/bin/sfxr
process 399813 is executing new program: /nix/store/3ajac2iikrqsbfqwf1hlshqvim991ali-sfxr-1.2.1/bin/.sfxr-wrapped
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/rir9pf0kz1mb84x5bd3yr0fx415yy423-glibc-2.33-123/lib/libthread_db.so.1".
[New Thread 0x7fffe1c43640 (LWP 399817)]
[Thread 0x7fffe1c43640 (LWP 399817) exited]
[New Thread 0x7fffe1c43640 (LWP 399818)]
^C
Thread 1 ".sfxr-wrapped" received signal SIGINT, Interrupt.
0x0000000000402493 in ddkLock () at sdlkit.h:77
77      sdlkit.h: No such file or directory.
(gdb) bt
#0  0x0000000000402493 in ddkLock () at sdlkit.h:77
#1  0x0000000000404971 in DrawScreen () at main.cpp:729
#2  0x00000000004049aa in ddkCalcFrame () at main.cpp:1117
#3  0x0000000000404a0b in loop () at sdlkit.h:227
#4  0x0000000000404d6b in main (argc=<optimized out>, argv=<optimized out>) at sdlkit.h:238
```
