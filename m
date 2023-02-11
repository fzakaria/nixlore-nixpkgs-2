From: "samsky72" <samsky72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: retroarchFull - build failure of libretro-picodrive-unstable-2022-12-20
Date: Sat, 11 Feb 2023 18:02:40 +0000
Message-ID: <213793.c1426840112@nixpkgs.nixlore.dev>
In-Reply-To: <213793@nixpkgs.nixlore.dev>
References: <213793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213793#issuecomment-1426840112
X-GitHub-Login: samsky72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I can see from https://github.com/libretro/picodrive/tree/master/pico/cd the libchdr is third-party library.  
And original source located on https://github.com/rtissera/libchdr.
There is 2 versions of lzma  -  19.00 and 22.01. 
```
In file included from pico/cd/libchdr/deps/lzma-19.00/src/Alloc.c:13:
pico/cd/libchdr/deps/lzma-22.01/include/Alloc.h:39:20: note: previous definition of 'g_AlignedAlloc' with type 'ISzAlloc'
   39 | #define g_MidAlloc g_AlignedAlloc
      |                    ^~~~~~~~~~~~~~
pico/cd/libchdr/deps/lzma-19.00/src/Alloc.c:246:16: note: in expansion of macro 'g_MidAlloc'
  246 | const ISzAlloc g_MidAlloc = { SzMidAlloc, SzMidFree };
```
May be I am wrong, but this error message looking strange for me, because source of Alloc.c version lzma-19.00 use header Alloc.h from lzma-22.01.
