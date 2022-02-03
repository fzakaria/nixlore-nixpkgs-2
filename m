From: "SirensOfTitan" <SirensOfTitan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsMacport: build fails on aarch64-darwin
Date: Thu, 03 Feb 2022 17:51:07 +0000
Message-ID: <127902.c1029246038@nixpkgs.nixlore.dev>
In-Reply-To: <127902@nixpkgs.nixlore.dev>
References: <127902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127902#issuecomment-1029246038
X-GitHub-Login: SirensOfTitan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teehemkay: No go, I still get crashes.  I'd classify myself as a nix novice though, perhaps I did something wrong.  @Atemu: any ideas or instructions from you and I'm happy to try them out.  Will try to be a little more responsive.

From lldb:
```
* thread #1, queue = 'com.apple.main-thread', stop reason = EXC_BAD_ACCESS (code=1, address=0x0)
    frame #0: 0x000000019ed50334 libobjc.A.dylib`objc_msgSend + 52
libobjc.A.dylib`objc_msgSend:
->  0x19ed50334 <+52>: ldp    x17, x9, [x13], #-0x10
    0x19ed50338 <+56>: cmp    x9, x1
    0x19ed5033c <+60>: b.ne   0x19ed5034c               ; <+76>
    0x19ed50340 <+64>: eor    x10, x10, x1
Target 0: (emacs-28.0.91) stopped.
```
`Applications/Emacs.app/Contents/MacOS/Emacs -Q`:
```
Fatal error 11: Segmentation fault
Backtrace:
0   Emacs                               0x000000010022386c deliver_thread_signal + 60
1   Emacs                               0x0000000100221fc4 seed_random + 0
2   Emacs                               0x00000001002238e8 handle_sigsegv + 64
3   libsystem_platform.dylib            0x000000019eedc4e4 _sigtramp + 56
4   libobjc.A.dylib                     0x000000019ed5738c _ZN19AutoreleasePoolPage12releaseUntilEPP11objc_object + 200
5   libobjc.A.dylib                     0x000000019ed53d68 objc_autoreleasePoolPop + 208
6   Emacs                               0x0000000100368630 mac_gui_loop + 92
7   Emacs                               0x000000010036855c main + 1116
8   dyld                                0x0000000100c250f4 start + 520
[1]    54325 segmentation fault  Applications/Emacs.app/Contents/MacOS/Emacs -Q
```
