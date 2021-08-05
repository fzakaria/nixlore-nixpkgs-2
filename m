From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium's crashpad-handler returns `--database is required` if `XDG_CONFIG_HOME` is not writable
Date: Thu, 05 Aug 2021 20:38:29 +0000
Message-ID: <132702.c893779897@nixpkgs.nixlore.dev>
In-Reply-To: <132702@nixpkgs.nixlore.dev>
References: <132702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132702#issuecomment-893779897
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was just a quick test to see if `XDG_CONFIG_HOME=/dev/null` changes anything, which it did. I don't use X11 anymore and didn't enable X11 forwarding for SSH so I was expecting that `Unable to open X display` error.

This is the complete output
```console
$ chromium --version
Chromium 90.0.4430.212 built on Debian 10.9, running on Debian 10.10
$ chromium
[11320:11320:0805/223923.919076:ERROR:browser_main_loop.cc(1386)] Unable to open X display.
$ env XDG_CONFIG_HOME=/dev/null chromium
[0805/223704.675557:FATAL:chrome_main_delegate.cc(448)] Check failed: process_type.empty(). Unable to get the user data directory for process type: zygote
#0 0x55915646c6b9 (/usr/lib/chromium/chromium+0x5b4b6b8)
#1 0x5591563d8923 (/usr/lib/chromium/chromium+0x5ab7922)
#2 0x5591563ebf92 (/usr/lib/chromium/chromium+0x5acaf91)
#3 0x5591563ec9be (/usr/lib/chromium/chromium+0x5acb9bd)
#4 0x559153782c51 (/usr/lib/chromium/chromium+0x2e61c50)
#5 0x5591563b16e6 (/usr/lib/chromium/chromium+0x5a906e5)
#6 0x5591563afd5f (/usr/lib/chromium/chromium+0x5a8ed5e)
#7 0x5591563afe9e (/usr/lib/chromium/chromium+0x5a8ee9d)
#8 0x559153782193 ChromeMain
#9 0x7f2e5593809b __libc_start_main
#10 0x55915378202a _start

Received signal 6
#0 0x55915646c6b9 (/usr/lib/chromium/chromium+0x5b4b6b8)
#1 0x5591563d8923 (/usr/lib/chromium/chromium+0x5ab7922)
#2 0x55915646c241 (/usr/lib/chromium/chromium+0x5b4b240)
#3 0x7f2e5ae21730 (/lib/x86_64-linux-gnu/libpthread-2.28.so+0x1272f)
#4 0x7f2e5594b7bb gsignal
#5 0x7f2e55936535 abort
#6 0x55915646b0a5 (/usr/lib/chromium/chromium+0x5b4a0a4)
#7 0x5591563ec3a3 (/usr/lib/chromium/chromium+0x5acb3a2)
#8 0x5591563ec9be (/usr/lib/chromium/chromium+0x5acb9bd)
#9 0x559153782c51 (/usr/lib/chromium/chromium+0x2e61c50)
#10 0x5591563b16e6 (/usr/lib/chromium/chromium+0x5a906e5)
#11 0x5591563afd5f (/usr/lib/chromium/chromium+0x5a8ed5e)
#12 0x5591563afe9e (/usr/lib/chromium/chromium+0x5a8ee9d)
#13 0x559153782193 ChromeMain
#14 0x7f2e5593809b __libc_start_main
#15 0x55915378202a _start
  r8: 0000000000000000  r9: 00007fffb41aa480 r10: 0000000000000008 r11: 0000000000000246
 r12: 000055915d830220 r13: 000055915d830230 r14: 00007fffb41aaf50 r15: 000000000000009a
  di: 0000000000000002  si: 00007fffb41aa480  bp: 00007fffb41aa6d0  bx: 0000000000000006
  dx: 0000000000000000  ax: 0000000000000000  cx: 00007f2e5594b7bb  sp: 00007fffb41aa480
  ip: 00007f2e5594b7bb efl: 0000000000000246 cgf: 002b000000000033 erf: 0000000000000000
 trp: 0000000000000000 msk: 0000000000000000 cr2: 0000000000000000
[end of stack trace]
Calling _exit(1). Core file will not be generated.
[0805/223704.691241:FATAL:chrome_main_delegate.cc(448)] Check failed: process_type.empty(). Unable to get the user data directory for process type: zygote
#0 0x564866b186b9 (/usr/lib/chromium/chromium+0x5b4b6b8)
#1 0x564866a84923 (/usr/lib/chromium/chromium+0x5ab7922)
#2 0x564866a97f92 (/usr/lib/chromium/chromium+0x5acaf91)
#3 0x564866a989be (/usr/lib/chromium/chromium+0x5acb9bd)
#4 0x564863e2ec51 (/usr/lib/chromium/chromium+0x2e61c50)
#5 0x564866a5d6e6 (/usr/lib/chromium/chromium+0x5a906e5)
#6 0x564866a5bd5f (/usr/lib/chromium/chromium+0x5a8ed5e)
#7 0x564866a5be9e (/usr/lib/chromium/chromium+0x5a8ee9d)
#8 0x564863e2e193 ChromeMain
#9 0x7f26b83ff09b __libc_start_main
#10 0x564863e2e02a _start

Received signal 6
#0 0x564866b186b9 (/usr/lib/chromium/chromium+0x5b4b6b8)
#1 0x564866a84923 (/usr/lib/chromium/chromium+0x5ab7922)
#2 0x564866b18241 (/usr/lib/chromium/chromium+0x5b4b240)
#3 0x7f26bd8e8730 (/lib/x86_64-linux-gnu/libpthread-2.28.so+0x1272f)
#4 0x7f26b84127bb gsignal
#5 0x7f26b83fd535 abort
#6 0x564866b170a5 (/usr/lib/chromium/chromium+0x5b4a0a4)
#7 0x564866a983a3 (/usr/lib/chromium/chromium+0x5acb3a2)
#8 0x564866a989be (/usr/lib/chromium/chromium+0x5acb9bd)
#9 0x564863e2ec51 (/usr/lib/chromium/chromium+0x2e61c50)
#10 0x564866a5d6e6 (/usr/lib/chromium/chromium+0x5a906e5)
#11 0x564866a5bd5f (/usr/lib/chromium/chromium+0x5a8ed5e)
#12 0x564866a5be9e (/usr/lib/chromium/chromium+0x5a8ee9d)
#13 0x564863e2e193 ChromeMain
#14 0x7f26b83ff09b __libc_start_main
#15 0x564863e2e02a _start
  r8: 0000000000000000  r9: 00007ffca5cf16d0 r10: 0000000000000008 r11: 0000000000000246
 r12: 000056486d2d72c0 r13: 000056486d2d72d0 r14: 00007ffca5cf21a0 r15: 000000000000009a
  di: 0000000000000002  si: 00007ffca5cf16d0  bp: 00007ffca5cf1920  bx: 0000000000000006
  dx: 0000000000000000  ax: 0000000000000000  cx: 00007f26b84127bb  sp: 00007ffca5cf16d0
  ip: 00007f26b84127bb efl: 0000000000000246 cgf: 002b000000000033 erf: 0000000000000000
 trp: 0000000000000000 msk: 0000000000000000 cr2: 0000000000000000
[end of stack trace]
Calling _exit(1). Core file will not be generated.
[11186:11186:0805/223704.698034:FATAL:zygote_host_impl_linux.cc(190)] Check failed: ReceiveFixedMessage(fds[0], kZygoteBootMessage, sizeof(kZygoteBootMessage), &boot_pid). 
#0 0x5584a48936b9 (/usr/lib/chromium/chromium+0x5b4b6b8)
#1 0x5584a47ff923 (/usr/lib/chromium/chromium+0x5ab7922)
#2 0x5584a4812f92 (/usr/lib/chromium/chromium+0x5acaf91)
#3 0x5584a48139be (/usr/lib/chromium/chromium+0x5acb9bd)
#4 0x5584a2ef3bbf (/usr/lib/chromium/chromium+0x41abbbe)
#5 0x5584a47d93bf (/usr/lib/chromium/chromium+0x5a913be)
#6 0x5584a2600b96 (/usr/lib/chromium/chromium+0x38b8b95)
#7 0x5584a26010f1 (/usr/lib/chromium/chromium+0x38b90f0)
#8 0x5584a47d8872 (/usr/lib/chromium/chromium+0x5a90871)
#9 0x5584a47d6d5f (/usr/lib/chromium/chromium+0x5a8ed5e)
#10 0x5584a47d6e9e (/usr/lib/chromium/chromium+0x5a8ee9d)
#11 0x5584a1ba9193 ChromeMain
#12 0x7f32734ac09b __libc_start_main
#13 0x5584a1ba902a _start

Received signal 6
#0 0x5584a48936b9 (/usr/lib/chromium/chromium+0x5b4b6b8)
#1 0x5584a47ff923 (/usr/lib/chromium/chromium+0x5ab7922)
#2 0x5584a4893241 (/usr/lib/chromium/chromium+0x5b4b240)
#3 0x7f3278995730 (/lib/x86_64-linux-gnu/libpthread-2.28.so+0x1272f)
#4 0x7f32734bf7bb gsignal
#5 0x7f32734aa535 abort
#6 0x5584a48920a5 (/usr/lib/chromium/chromium+0x5b4a0a4)
#7 0x5584a48133a3 (/usr/lib/chromium/chromium+0x5acb3a2)
#8 0x5584a48139be (/usr/lib/chromium/chromium+0x5acb9bd)
#9 0x5584a2ef3bbf (/usr/lib/chromium/chromium+0x41abbbe)
#10 0x5584a47d93bf (/usr/lib/chromium/chromium+0x5a913be)
#11 0x5584a2600b96 (/usr/lib/chromium/chromium+0x38b8b95)
#12 0x5584a26010f1 (/usr/lib/chromium/chromium+0x38b90f0)
#13 0x5584a47d8872 (/usr/lib/chromium/chromium+0x5a90871)
#14 0x5584a47d6d5f (/usr/lib/chromium/chromium+0x5a8ed5e)
#15 0x5584a47d6e9e (/usr/lib/chromium/chromium+0x5a8ee9d)
#16 0x5584a1ba9193 ChromeMain
#17 0x7f32734ac09b __libc_start_main
#18 0x5584a1ba902a _start
  r8: 0000000000000000  r9: 00007fff416ffc70 r10: 0000000000000008 r11: 0000000000000246
 r12: 00005584ab9585d0 r13: 00005584ab9585e0 r14: 00007fff41700740 r15: 00000000000000ac
  di: 0000000000000002  si: 00007fff416ffc70  bp: 00007fff416ffec0  bx: 0000000000000006
  dx: 0000000000000000  ax: 0000000000000000  cx: 00007f32734bf7bb  sp: 00007fff416ffc70
  ip: 00007f32734bf7bb efl: 0000000000000246 cgf: 002b000000000033 erf: 0000000000000000
 trp: 0000000000000000 msk: 0000000000000000 cr2: 0000000000000000
[end of stack trace]
Calling _exit(1). Core file will not be generated.
```
