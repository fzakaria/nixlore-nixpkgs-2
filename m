From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamlink-twitch-gui-bin: 1.11.0 -> 2.0.0
Date: Fri, 25 Feb 2022 15:50:23 +0000
Message-ID: <159783.c1050970693@nixpkgs.nixlore.dev>
In-Reply-To: <159783@nixpkgs.nixlore.dev>
References: <159783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159783#issuecomment-1050970693
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rileyinman it ran on your side?

I got a crash:

```
❯ result/bin/streamlink-twitch-gui
[507528:507528:0225/104817.933716:FATAL:gtk_ui.cc(332)] Check failed: LoadGtk().
#0 0x7f874c106463 (/nix/store/bf5zbxnprvyb4vks6g9pb6wf4a32b1iw-streamlink-twitch-gui-bin-2.0.0/opt/streamlink-twitch-gui/lib/libnw.so+0x57b5462)
#1 0x7f874c119a8e (/nix/store/bf5zbxnprvyb4vks6g9pb6wf4a32b1iw-streamlink-twitch-gui-bin-2.0.0/opt/streamlink-twitch-gui/lib/libnw.so+0x57c8a8d)
#2 0x7f874c11a63e (/nix/store/bf5zbxnprvyb4vks6g9pb6wf4a32b1iw-streamlink-twitch-gui-bin-2.0.0/opt/streamlink-twitch-gui/lib/libnw.so+0x57c963d)
#3 0x7f874f385da7 (/nix/store/bf5zbxnprvyb4vks6g9pb6wf4a32b1iw-streamlink-twitch-gui-bin-2.0.0/opt/streamlink-twitch-gui/lib/libnw.so+0x8a34da6)
#4 0x7f874f38af3f (/nix/store/bf5zbxnprvyb4vks6g9pb6wf4a32b1iw-streamlink-twitch-gui-bin-2.0.0/opt/streamlink-twitch-gui/lib/libnw.so+0x8a39f3e)
#5 0x7f874f2da545 (/nix/store/bf5zbxnprvyb4vks6g9pb6wf4a32b1iw-streamlink-twitch-gui-bin-2.0.0/opt/streamlink-twitch-gui/lib/libnw.so+0x8989544)
#6 0x7f874bce9439 (/nix/store/bf5zbxnprvyb4vks6g9pb6wf4a32b1iw-streamlink-twitch-gui-bin-2.0.0/opt/streamlink-twitch-gui/lib/libnw.so+0x5398438)
#7 0x7f8749c7944a (/nix/store/bf5zbxnprvyb4vks6g9pb6wf4a32b1iw-streamlink-twitch-gui-bin-2.0.0/opt/streamlink-twitch-gui/lib/libnw.so+0x3328449)
#8 0x7f8749c79d6a (/nix/store/bf5zbxnprvyb4vks6g9pb6wf4a32b1iw-streamlink-twitch-gui-bin-2.0.0/opt/streamlink-twitch-gui/lib/libnw.so+0x3328d69)
#9 0x7f8749c760e8 (/nix/store/bf5zbxnprvyb4vks6g9pb6wf4a32b1iw-streamlink-twitch-gui-bin-2.0.0/opt/streamlink-twitch-gui/lib/libnw.so+0x33250e7)
#10 0x7f874bc71d75 (/nix/store/bf5zbxnprvyb4vks6g9pb6wf4a32b1iw-streamlink-twitch-gui-bin-2.0.0/opt/streamlink-twitch-gui/lib/libnw.so+0x5320d74)
#11 0x7f874bc717e3 (/nix/store/bf5zbxnprvyb4vks6g9pb6wf4a32b1iw-streamlink-twitch-gui-bin-2.0.0/opt/streamlink-twitch-gui/lib/libnw.so+0x53207e2)
#12 0x7f874bc6ef26 (/nix/store/bf5zbxnprvyb4vks6g9pb6wf4a32b1iw-streamlink-twitch-gui-bin-2.0.0/opt/streamlink-twitch-gui/lib/libnw.so+0x531df25)
#13 0x7f874bc6fa9b (/nix/store/bf5zbxnprvyb4vks6g9pb6wf4a32b1iw-streamlink-twitch-gui-bin-2.0.0/opt/streamlink-twitch-gui/lib/libnw.so+0x531ea9a)
#14 0x7f87489a7866 ChromeMain
#15 0x7f8746763790 __libc_start_main
Crash keys:
  "io_scheduler_async_stack" = "0x7F874A2A2914 0x0"
  "variations" = "19ebe09a-720b026c,23a898eb-fc93cf74,5f2c0f7c-3f4a17df,e4a357e9-3f4a17df,"
  "num-experiments" = "4"
  "switch-7" = "--user-data-dir=/home/bbigras/.config/streamlink-twitch-gui"
  "switch-6" = "--disable-features=nw2"
  "switch-5" = "--disable-smooth-scrolling"
  "switch-4" = "--enable-features=NativeNotifications"
  "switch-3" = "--disable-devtools"
  "switch-2" = "--enable-crashpad"
  "switch-1" = "--no-version-check"
  "num-switches" = "7"
  "osarch" = "x86_64"
  "pid" = "507528"
  "ptype" = "browser"

[0225/104817.946164:ERROR:process_memory_range.cc(75)] read out of range
Received signal 6
#0 0x7f874c106463 (/nix/store/bf5zbxnprvyb4vks6g9pb6wf4a32b1iw-streamlink-twitch-gui-bin-2.0.0/opt/streamlink-twitch-gui/lib/libnw.so+0x57b5462)
#1 0x7f874c19c321 (/nix/store/bf5zbxnprvyb4vks6g9pb6wf4a32b1iw-streamlink-twitch-gui-bin-2.0.0/opt/streamlink-twitch-gui/lib/libnw.so+0x584b320)
#2 0x7f874693eee0 (/nix/store/4s21k8k7p1mfik0b33r2spq5hq7774k1-glibc-2.33-108/lib/libpthread-2.33.so+0x12edf)
#3 0x7f874c119f17 (/nix/store/bf5zbxnprvyb4vks6g9pb6wf4a32b1iw-streamlink-twitch-gui-bin-2.0.0/opt/streamlink-twitch-gui/lib/libnw.so+0x57c8f16)
#4 0x7f874c11a63e (/nix/store/bf5zbxnprvyb4vks6g9pb6wf4a32b1iw-streamlink-twitch-gui-bin-2.0.0/opt/streamlink-twitch-gui/lib/libnw.so+0x57c963d)
#5 0x7f874f385da7 (/nix/store/bf5zbxnprvyb4vks6g9pb6wf4a32b1iw-streamlink-twitch-gui-bin-2.0.0/opt/streamlink-twitch-gui/lib/libnw.so+0x8a34da6)
#6 0x7f874f38af3f (/nix/store/bf5zbxnprvyb4vks6g9pb6wf4a32b1iw-streamlink-twitch-gui-bin-2.0.0/opt/streamlink-twitch-gui/lib/libnw.so+0x8a39f3e)
#7 0x7f874f2da545 (/nix/store/bf5zbxnprvyb4vks6g9pb6wf4a32b1iw-streamlink-twitch-gui-bin-2.0.0/opt/streamlink-twitch-gui/lib/libnw.so+0x8989544)
#8 0x7f874bce9439 (/nix/store/bf5zbxnprvyb4vks6g9pb6wf4a32b1iw-streamlink-twitch-gui-bin-2.0.0/opt/streamlink-twitch-gui/lib/libnw.so+0x5398438)
#9 0x7f8749c7944a (/nix/store/bf5zbxnprvyb4vks6g9pb6wf4a32b1iw-streamlink-twitch-gui-bin-2.0.0/opt/streamlink-twitch-gui/lib/libnw.so+0x3328449)
#10 0x7f8749c79d6a (/nix/store/bf5zbxnprvyb4vks6g9pb6wf4a32b1iw-streamlink-twitch-gui-bin-2.0.0/opt/streamlink-twitch-gui/lib/libnw.so+0x3328d69)
#11 0x7f8749c760e8 (/nix/store/bf5zbxnprvyb4vks6g9pb6wf4a32b1iw-streamlink-twitch-gui-bin-2.0.0/opt/streamlink-twitch-gui/lib/libnw.so+0x33250e7)
#12 0x7f874bc71d75 (/nix/store/bf5zbxnprvyb4vks6g9pb6wf4a32b1iw-streamlink-twitch-gui-bin-2.0.0/opt/streamlink-twitch-gui/lib/libnw.so+0x5320d74)
#13 0x7f874bc717e3 (/nix/store/bf5zbxnprvyb4vks6g9pb6wf4a32b1iw-streamlink-twitch-gui-bin-2.0.0/opt/streamlink-twitch-gui/lib/libnw.so+0x53207e2)
#14 0x7f874bc6ef26 (/nix/store/bf5zbxnprvyb4vks6g9pb6wf4a32b1iw-streamlink-twitch-gui-bin-2.0.0/opt/streamlink-twitch-gui/lib/libnw.so+0x531df25)
#15 0x7f874bc6fa9b (/nix/store/bf5zbxnprvyb4vks6g9pb6wf4a32b1iw-streamlink-twitch-gui-bin-2.0.0/opt/streamlink-twitch-gui/lib/libnw.so+0x531ea9a)
#16 0x7f87489a7866 ChromeMain
#17 0x7f8746763790 __libc_start_main
  r8: 0000000000000000  r9: 00007fffb01898e0 r10: 0000000000000008 r11: 0000000000000246
 r12: 0000000000000051 r13: 0000562effd84600 r14: 0000562effd84610 r15: 0000562effd84618
  di: 0000000000000002  si: 00007fffb01898e0  bp: 00007fffb0189b20  bx: 0000000000000006
  dx: 0000000000000000  ax: 0000000000000000  cx: 00007f8746777bda  sp: 00007fffb0189958
  ip: 00007f8746777bda efl: 0000000000000246 cgf: 002b000000000033 erf: 0000000000000000
 trp: 0000000000000000 msk: 0000000000000000 cr2: 0000000000000000
[end of stack trace]
zsh: IOT instruction (core dumped)  result/bin/streamlink-twitch-gui
```

I'm wondering if it only runs with the desktop file or something.
