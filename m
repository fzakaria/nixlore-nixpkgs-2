From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsMacport: get rid of stdenv override, fix aarch64-darwin build
Date: Sat, 18 Sep 2021 15:23:43 +0000
Message-ID: <138424.c922327854@nixpkgs.nixlore.dev>
In-Reply-To: <138424@nixpkgs.nixlore.dev>
References: <138424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138424#issuecomment-922327854
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, seems like it's unstable on aarch64 suddenly. Investigating.
```
Process 11508 launched: '/nix/store/9kznfvwsww0gy6f6hyhnr2pm0d5jq437-emacs-mac-27.2-8.2/Applications/Emacs.app/Contents/MacOS/Emacs' (arm64)
2021-09-18 18:21:25.430863+0300 Emacs[11508:927600] +[MTLIOAccelDevice registerDevices]: Zero Metal services found
Process 11508 stopped
* thread #1, queue = 'com.apple.main-thread', stop reason = EXC_BAD_ACCESS (code=1, address=0x0)
    frame #0: 0x0000000191fef254 libobjc.A.dylib`objc_msgSend + 52
libobjc.A.dylib`objc_msgSend:
->  0x191fef254 <+52>: ldp    x17, x9, [x13], #-0x10
    0x191fef258 <+56>: cmp    x9, x1
    0x191fef25c <+60>: b.ne   0x191fef26c               ; <+76>
    0x191fef260 <+64>: eor    x10, x10, x1
Target 0: (Emacs) stopped.
(lldb) bt
* thread #1, queue = 'com.apple.main-thread', stop reason = EXC_BAD_ACCESS (code=1, address=0x0)
  * frame #0: 0x0000000191fef254 libobjc.A.dylib`objc_msgSend + 52
    frame #1: 0x000000019201280c libobjc.A.dylib`AutoreleasePoolPage::releaseUntil(objc_object**) + 204
    frame #2: 0x0000000191ff0e0c libobjc.A.dylib`objc_autoreleasePoolPop + 212
    frame #3: 0x000000010020d37c Emacs`mac_gui_loop + 92
    frame #4: 0x000000010020d2a8 Emacs`main + 1116
    frame #5: 0x0000000192175430 libdyld.dylib`start + 4
(lldb)
```
