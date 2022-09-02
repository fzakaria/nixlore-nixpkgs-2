From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Easyeffects crashes when Echo Canceller is used
Date: Fri, 02 Sep 2022 17:46:51 +0000
Message-ID: <189481.c1235761889@nixpkgs.nixlore.dev>
In-Reply-To: <189481@nixpkgs.nixlore.dev>
References: <189481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189481#issuecomment-1235761889
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me it reproduced with gdb:
```
~ ➜ gdb easyeffects
GNU gdb (GDB) 12.1
Copyright (C) 2022 Free Software Foundation, Inc.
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
Reading symbols from easyeffects...
(No debugging symbols found in easyeffects)
(gdb) catch signal SIGKILL
Catchpoint 1 (signal SIGKILL)
(gdb) catch syscall kill
Catchpoint 2 (syscall 'kill' [62])
(gdb) run
Starting program: /nix/store/dsqf2j65ziqfni995dw45wjz418n9gqk-system-path/bin/easyeffects
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/fz54faknl123dimzz6jsppw193lx2mip-glibc-2.35-163/lib/libthread_db.so.1".
process 4766 is executing new program: /nix/store/jv4q9m0hx3k3f3lbghyvsfnhpbl69nrk-easyeffects-6.2.8/bin/.easyeffects-wrapped
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/fz54faknl123dimzz6jsppw193lx2mip-glibc-2.35-163/lib/libthread_db.so.1".
[New Thread 0x7ffff3092640 (LWP 4769)]
[New Thread 0x7ffff2857640 (LWP 4770)]
[New Thread 0x7ffff2056640 (LWP 4771)]
[New Thread 0x7ffff1855640 (LWP 4772)]
[New Thread 0x7ffff1053640 (LWP 4773)]

(easyeffects:4766): Gtk-WARNING **: 20:45:29.890: Unknown key gtk-button-images in /home/kurnevsky/.config/gtk-4.0/settings.ini

(easyeffects:4766): Gtk-WARNING **: 20:45:29.890: Unknown key gtk-menu-images in /home/kurnevsky/.config/gtk-4.0/settings.ini

(easyeffects:4766): Gtk-WARNING **: 20:45:29.890: Unknown key gtk-toolbar-style in /home/kurnevsky/.config/gtk-4.0/settings.ini
[Thread 0x7ffff1855640 (LWP 4772) exited]

(easyeffects:4766): Adwaita-WARNING **: 20:45:30.125: Using GtkSettings:gtk-application-prefer-dark-theme with libadwaita is unsupported. Please use AdwStyleManager:color-scheme instead.
[New Thread 0x7ffff1855640 (LWP 4775)]
[New Thread 0x7fffdea50640 (LWP 4776)]
[New Thread 0x7fffde192640 (LWP 4804)]
[New Thread 0x7fffdcedb640 (LWP 4805)]
[New Thread 0x7fffc7fff640 (LWP 4806)]
[New Thread 0x7fffc77fe640 (LWP 4807)]
[New Thread 0x7fffc6ffd640 (LWP 4808)]
[New Thread 0x7fffc67fc640 (LWP 4809)]
[New Thread 0x7fffc5ffb640 (LWP 4810)]
[New Thread 0x7fffc57fa640 (LWP 4811)]
[New Thread 0x7fffc4ff9640 (LWP 4812)]
[New Thread 0x7fffae7f0640 (LWP 4816)]
[New Thread 0x7fffadfef640 (LWP 4817)]
[New Thread 0x7fffad7ee640 (LWP 4818)]
[New Thread 0x7fffacfed640 (LWP 4819)]
[New Thread 0x7fff98db1640 (LWP 4820)]
[New Thread 0x7fff83fff640 (LWP 4821)]
[New Thread 0x7fff7b7fe640 (LWP 4822)]
[New Thread 0x7fff837fe640 (LWP 4823)]
[New Thread 0x7fff82ffd640 (LWP 4824)]
[Thread 0x7fffc57fa640 (LWP 4811) exited]
[Thread 0x7ffff1053640 (LWP 4773) exited]
[Thread 0x7fffc77fe640 (LWP 4807) exited]
[Thread 0x7fffc7fff640 (LWP 4806) exited]
[Thread 0x7fffc6ffd640 (LWP 4808) exited]
[Thread 0x7fffdcedb640 (LWP 4805) exited]
[Thread 0x7fffc4ff9640 (LWP 4812) exited]
[Thread 0x7fffc5ffb640 (LWP 4810) exited]
[Thread 0x7fffde192640 (LWP 4804) exited]
[New Thread 0x7fffde192640 (LWP 4847)]
[New Thread 0x7fffc5ffb640 (LWP 4848)]
[Thread 0x7fffde192640 (LWP 4847) exited]
[Thread 0x7fffc5ffb640 (LWP 4848) exited]
[New Thread 0x7fffc5ffb640 (LWP 4849)]
[New Thread 0x7fffde192640 (LWP 4850)]
[New Thread 0x7fffc4ff9640 (LWP 4851)]
[New Thread 0x7fffdcedb640 (LWP 4852)]
[New Thread 0x7fffc7fff640 (LWP 4853)]
[New Thread 0x7fffc77fe640 (LWP 4854)]
[Thread 0x7fffc7fff640 (LWP 4853) exited]
[New Thread 0x7fffc7fff640 (LWP 4855)]
[New Thread 0x7fffc6ffd640 (LWP 4856)]
[Thread 0x7fffc77fe640 (LWP 4854) exited]
[Thread 0x7fffc7fff640 (LWP 4855) exited]
[New Thread 0x7fffc7fff640 (LWP 4857)]
[New Thread 0x7fffc77fe640 (LWP 4858)]
[Thread 0x7fffc6ffd640 (LWP 4856) exited]
[Thread 0x7fffc7fff640 (LWP 4857) exited]
[Thread 0x7fffc77fe640 (LWP 4858) exited]
[New Thread 0x7fffc77fe640 (LWP 4859)]
[New Thread 0x7fffc7fff640 (LWP 4860)]
[Thread 0x7fffc77fe640 (LWP 4859) exited]
[New Thread 0x7fffc77fe640 (LWP 4861)]
[New Thread 0x7fffc6ffd640 (LWP 4862)]
[Thread 0x7fffc7fff640 (LWP 4860) exited]
[Thread 0x7fffc77fe640 (LWP 4861) exited]
[Thread 0x7fffc6ffd640 (LWP 4862) exited]
[Thread 0x7fffdcedb640 (LWP 4852) exited]
[Thread 0x7fffde192640 (LWP 4850) exited]
[Thread 0x7fffc5ffb640 (LWP 4849) exited]
[Thread 0x7fffc4ff9640 (LWP 4851) exited]
[New Thread 0x7fffc4ff9640 (LWP 4916)]
[Thread 0x7fffc67fc640 (LWP 4809) exited]
[Thread 0x7fffc4ff9640 (LWP 4916) exited]
[Thread 0x7fff82ffd640 (LWP 4824) exited]
[Thread 0x7fff837fe640 (LWP 4823) exited]
[Thread 0x7fff7b7fe640 (LWP 4822) exited]
[Thread 0x7fff83fff640 (LWP 4821) exited]
[Thread 0x7fff98db1640 (LWP 4820) exited]
[Thread 0x7fffacfed640 (LWP 4819) exited]
[Thread 0x7fffad7ee640 (LWP 4818) exited]
[Thread 0x7fffadfef640 (LWP 4817) exited]
[Thread 0x7fffae7f0640 (LWP 4816) exited]
[Thread 0x7fffdea50640 (LWP 4776) exited]
[Thread 0x7ffff1855640 (LWP 4775) exited]
[Thread 0x7ffff2056640 (LWP 4771) exited]
[Thread 0x7ffff2857640 (LWP 4770) exited]
[Thread 0x7ffff3092640 (LWP 4769) exited]

Program terminated with signal SIGKILL, Killed.
The program no longer exists.
```
Maybe it's terminated when child `.easyeffects-wrapped` process is crashed?
