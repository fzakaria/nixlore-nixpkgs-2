From: "baduhai" <baduhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: retroarchFull - build failure of libretro-picodrive-unstable-2022-12-20
Date: Sat, 11 Feb 2023 02:05:54 +0000
Message-ID: <213793.c1426572400@nixpkgs.nixlore.dev>
In-Reply-To: <213793@nixpkgs.nixlore.dev>
References: <213793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213793#issuecomment-1426572400
X-GitHub-Login: baduhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting the same error:

```
error: builder for '/nix/store/9ylkchc5qvjzw42qlgxqwdhh20wgscwg-libretro-picodrive-unstable-2022-12-20.drv' failed with exit code 2;
       last 25 log lines:
       >       |                    ^~~~~~~~~~~~~~
       > pico/cd/libchdr/deps/lzma-19.00/src/Alloc.c:250:16: note: in expansion of macro 'g_BigAlloc'
       >   250 | const ISzAlloc g_BigAlloc = { SzBigAlloc, SzBigFree };
       >       |                ^~~~~~~~~~
       > pico/cd/libchdr/deps/lzma-22.01/include/Alloc.h:39:20: note: previous definition of 'g_AlignedAlloc' with type 'ISzAlloc'
       >    39 | #define g_MidAlloc g_AlignedAlloc
       >       |                    ^~~~~~~~~~~~~~
       > pico/cd/libchdr/deps/lzma-19.00/src/Alloc.c:246:16: note: in expansion of macro 'g_MidAlloc'
       >   246 | const ISzAlloc g_MidAlloc = { SzMidAlloc, SzMidFree };
       >       |                ^~~~~~~~~~
       > pico/cd/libchdr/deps/lzma-19.00/src/Alloc.c:382:16: error: redefinition of 'g_AlignedAlloc'
       >   382 | const ISzAlloc g_AlignedAlloc = { SzAlignedAlloc, SzAlignedFree };
       >       |                ^~~~~~~~~~~~~~
       > In file included from pico/cd/libchdr/deps/lzma-19.00/src/Alloc.c:13:
       > pico/cd/libchdr/deps/lzma-22.01/include/Alloc.h:39:20: note: previous definition of 'g_AlignedAlloc' with type 'ISzAlloc'
       >    39 | #define g_MidAlloc g_AlignedAlloc
       >       |                    ^~~~~~~~~~~~~~
       > pico/cd/libchdr/deps/lzma-19.00/src/Alloc.c:246:16: note: in expansion of macro 'g_MidAlloc'
       >   246 | const ISzAlloc g_MidAlloc = { SzMidAlloc, SzMidFree };
       >       |                ^~~~~~~~~~
       > gcc -c -opico/cd/libchdr/deps/lzma-19.00/src/Sort.o pico/cd/libchdr/deps/lzma-19.00/src/Sort.c  -Ipico/cd/libchdr/include  -Ipico/cd/libchdr/deps/lzma-22.01/include  -Ipico/cd/libchdr/deps/lzma-19.00/include -I platform/libretro/libretro-common/include -I platform/libretro/libretro-common/include/compat -I platform/libretro/libretro-common/include/encodings -I platform/libretro/libretro-common/include/streams -I platform/libretro/libretro-common/include/string -I platform/libretro/libretro-common/include/vfs -DGIT_VERSION=\"unknown\" -DFAMEC_NO_GOTOS -DNO_ZLIB -D__LIBRETRO__ -DUSE_LIBRETRO_VFS -fPIC -O3 -DNDEBUG -I/build/source -falign-functions=2 -DUSE_LIBCHDR -Izlib -DEMU_F68K -D_USE_CZ80 -DDRC_SH2 -D_7ZIP_ST
       > gcc -c -opico/cd/libchdr/deps/lzma-19.00/src/LzmaDec.o pico/cd/libchdr/deps/lzma-19.00/src/LzmaDec.c  -Ipico/cd/libchdr/include  -Ipico/cd/libchdr/deps/lzma-22.01/include  -Ipico/cd/libchdr/deps/lzma-19.00/include -I platform/libretro/libretro-common/include -I platform/libretro/libretro-common/include/compat -I platform/libretro/libretro-common/include/encodings -I platform/libretro/libretro-common/include/streams -I platform/libretro/libretro-common/include/string -I platform/libretro/libretro-common/include/vfs -DGIT_VERSION=\"unknown\" -DFAMEC_NO_GOTOS -DNO_ZLIB -D__LIBRETRO__ -DUSE_LIBRETRO_VFS -fPIC -O3 -DNDEBUG -I/build/source -falign-functions=2 -DUSE_LIBCHDR -Izlib -DEMU_F68K -D_USE_CZ80 -DDRC_SH2 -D_7ZIP_ST
       > make: *** [Makefile:385: pico/cd/libchdr/deps/lzma-19.00/src/LzmaEnc.o] Error 1
       > make: *** Waiting for unfinished jobs....
       > make: *** [Makefile:385: pico/cd/libchdr/deps/lzma-19.00/src/Alloc.o] Error 1
       For full logs, run 'nix log /nix/store/9ylkchc5qvjzw42qlgxqwdhh20wgscwg-libretro-picodrive-unstable-2022-12-20.drv'.
```
