From: "Ashvith10" <Ashvith10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nvidia-settings` app won't launch
Date: Wed, 09 Aug 2023 15:39:24 +0000
Message-ID: <248119.c1671646278@nixpkgs.nixlore.dev>
In-Reply-To: <248119@nixpkgs.nixlore.dev>
References: <248119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248119#issuecomment-1671646278
X-GitHub-Login: Ashvith10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kiskae Here's the GDB output:
```sh
gdb nvidia-settings 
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
Reading symbols from nvidia-settings...
(No debugging symbols found in nvidia-settings)
(gdb) run
Starting program: /nix/store/1k13j8z6wi3wxy4l8q3ik83156bk6gn1-system-path/bin/nvidia-settings 
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/46m4xx889wlhsdj72j38fnlyyvvvvbyb-glibc-2.37-8/lib/libthread_db.so.1".
process 25283 is executing new program: /nix/store/rlhaiyy5lwxcbr3s9jvikgai3lg6q5yr-nvidia-settings-535.86.05/bin/.nvidia-settings-wrapped
warning: Loadable section ".dynstr" outside of ELF segments
  in /nix/store/rlhaiyy5lwxcbr3s9jvikgai3lg6q5yr-nvidia-settings-535.86.05/bin/.nvidia-settings-wrapped
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/46m4xx889wlhsdj72j38fnlyyvvvvbyb-glibc-2.37-8/lib/libthread_db.so.1".
[New Thread 0x7ffff57ff6c0 (LWP 25286)]
[New Thread 0x7fffeffff6c0 (LWP 25287)]
[New Thread 0x7ffff4ffe6c0 (LWP 25288)]
[New Thread 0x7fffef7fe6c0 (LWP 25289)]
[New Thread 0x7fffeeffd6c0 (LWP 25290)]

Thread 1 ".nvidia-setting" received signal SIGABRT, Aborted.
0x00007ffff7c08adc in __pthread_kill_implementation ()
   from /nix/store/46m4xx889wlhsdj72j38fnlyyvvvvbyb-glibc-2.37-8/lib/libc.so.6
(gdb) 
```
