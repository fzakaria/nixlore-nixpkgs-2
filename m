From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsMacport: get rid of stdenv override, fix aarch64-darwin build
Date: Tue, 01 Mar 2022 10:53:51 +0000
Message-ID: <138424.c1055298184@nixpkgs.nixlore.dev>
In-Reply-To: <138424@nixpkgs.nixlore.dev>
References: <138424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138424#issuecomment-1055298184
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder why our emacsMacport crashes but @railwaycat's build doesn't.

```
Fatal error 11: Segmentation fault
Backtrace:
0   Emacs                               0x0000000102389c24 deliver_thread_signal + 60
1   Emacs                               0x00000001023885d0 seed_random + 0
2   Emacs                               0x0000000102389ca0 handle_sigsegv + 64
3   libsystem_platform.dylib            0x000000018c6704e4 _sigtramp + 56
4   ???                                 0xffff80018c4e4664 0x0 + 18446603342870103652
5   libobjc.A.dylib                     0x000000018c4e4664 _objc_msgSend_uncached + 68
6   libobjc.A.dylib                     0x000000018c508f70 _ZN11objc_object17sidetable_releaseEbb + 228
7   libobjc.A.dylib                     0x000000018c4eb38c _ZN19AutoreleasePoolPage12releaseUntilEPP11objc_object + 200
8   libobjc.A.dylib                     0x000000018c4e7d68 objc_autoreleasePoolPop + 208
9   Emacs                               0x00000001024b90b4 mac_gui_loop + 92
10  Emacs                               0x00000001024b8fe0 main + 1116
11  dyld                                0x0000000102cf90f4 start + 520
Segmentation fault: 11
```
