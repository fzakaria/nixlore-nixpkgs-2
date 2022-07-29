From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build of pkgsCross.aarch64-multiplatform.openalSoft with pipewire fails
Date: Fri, 29 Jul 2022 19:50:32 +0000
Message-ID: <183774.c1199895278@nixpkgs.nixlore.dev>
In-Reply-To: <183774@nixpkgs.nixlore.dev>
References: <183774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183774#issuecomment-1199895278
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lib.optional (stdenv.buildPlatform != stdenv.hostPlatform) stdenv.cc.libc`
is suspicious
https://github.com/NixOS/nixpkgs/blob/a016165b6bec90d364e76e9bd0070fa4b58499b5/pkgs/development/libraries/openal-soft/default.nix#L32
added in
https://github.com/NixOS/nixpkgs/commit/1674e25fb15f3dd83a7338f4b252a6789ded5fc0

if it is made unconditional the build fails with
```
openal-soft> /nix/store/xr6s02lgjmqcjfidslqzm63ns29j7lzg-gcc-11.3.0/include/c++/11.3.0/cmath:45:15: fatal error: math.h: No such file or directory
openal-soft>    45 | #include_next <math.h>
openal-soft>       |               ^~~~~~~~
openal-soft> compilation terminated.
openal-soft> make[2]: *** [CMakeFiles/common.dir/build.make:76: CMakeFiles/common.dir/common/alcomplex.cpp.o] Error 1
openal-soft> make[2]: *** Waiting for unfinished jobs....
openal-soft> In file included from /nix/store/xr6s02lgjmqcjfidslqzm63ns29j7lzg-gcc-11.3.0/include/c++/11.3.0/bits/stl_algo.h:59,
openal-soft>                  from /nix/store/xr6s02lgjmqcjfidslqzm63ns29j7lzg-gcc-11.3.0/include/c++/11.3.0/algorithm:62,
openal-soft>                  from /build/source/common/almalloc.h:4,
openal-soft>                  from /build/source/common/almalloc.cpp:4:
openal-soft> /nix/store/xr6s02lgjmqcjfidslqzm63ns29j7lzg-gcc-11.3.0/include/c++/11.3.0/cstdlib:75:15: fatal error: stdlib.h: No such file or directory
openal-soft>    75 | #include_next <stdlib.h>
openal-soft>       |               ^~~~~~~~~~
openal-soft> compilation terminated.
openal-soft> make[2]: *** [CMakeFiles/common.dir/build.make:104: CMakeFiles/common.dir/common/almalloc.cpp.o] Error 1
openal-soft> In file included from /nix/store/xr6s02lgjmqcjfidslqzm63ns29j7lzg-gcc-11.3.0/include/c++/11.3.0/bits/stl_algo.h:59,
openal-soft>                  from /nix/store/xr6s02lgjmqcjfidslqzm63ns29j7lzg-gcc-11.3.0/include/c++/11.3.0/algorithm:62,
openal-soft>                  from /build/source/common/polyphase_resampler.cpp:4:
openal-soft> /nix/store/xr6s02lgjmqcjfidslqzm63ns29j7lzg-gcc-11.3.0/include/c++/11.3.0/cstdlib:75:15: fatal error: stdlib.h: No such file or directory
openal-soft>    75 | #include_next <stdlib.h>
openal-soft>       |               ^~~~~~~~~~
openal-soft> compilation terminated.
openal-soft> make[2]: *** [CMakeFiles/common.dir/build.make:146: CMakeFiles/common.dir/common/polyphase_resampler.cpp.o] Error 1
openal-soft> In file included from /nix/store/xr6s02lgjmqcjfidslqzm63ns29j7lzg-gcc-11.3.0/include/c++/11.3.0/ext/string_conversions.h:41,
openal-soft>                  from /nix/store/xr6s02lgjmqcjfidslqzm63ns29j7lzg-gcc-11.3.0/include/c++/11.3.0/bits/basic_string.h:6608,
openal-soft>                  from /nix/store/xr6s02lgjmqcjfidslqzm63ns29j7lzg-gcc-11.3.0/include/c++/11.3.0/string:55,
openal-soft>                  from /build/source/common/strutils.h:4,
openal-soft>                  from /build/source/common/dynload.cpp:6:
openal-soft> /nix/store/xr6s02lgjmqcjfidslqzm63ns29j7lzg-gcc-11.3.0/include/c++/11.3.0/cstdlib:75:15: fatal error: stdlib.h: No such file or directory
openal-soft>    75 | #include_next <stdlib.h>
openal-soft>       |               ^~~~~~~~~~
openal-soft> compilation terminated.
openal-soft> make[2]: *** [CMakeFiles/common.dir/build.make:132: CMakeFiles/common.dir/common/dynload.cpp.o] Error 1
openal-soft> In file included from /nix/store/xr6s02lgjmqcjfidslqzm63ns29j7lzg-gcc-11.3.0/include/c++/11.3.0/ext/string_conversions.h:41,
openal-soft>                  from /nix/store/xr6s02lgjmqcjfidslqzm63ns29j7lzg-gcc-11.3.0/include/c++/11.3.0/bits/basic_string.h:6608,
openal-soft>                  from /nix/store/xr6s02lgjmqcjfidslqzm63ns29j7lzg-gcc-11.3.0/include/c++/11.3.0/string:55,
openal-soft>                  from /build/source/common/strutils.h:4,
openal-soft>                  from /build/source/common/strutils.cpp:4:
openal-soft> /nix/store/xr6s02lgjmqcjfidslqzm63ns29j7lzg-gcc-11.3.0/include/c++/11.3.0/cstdlib:75:15: fatal error: stdlib.h: No such file or directory
openal-soft>    75 | #include_next <stdlib.h>
openal-soft>       |               ^~~~~~~~~~
openal-soft> compilation terminated.
openal-soft> In file included from /nix/store/xr6s02lgjmqcjfidslqzm63ns29j7lzg-gcc-11.3.0/include/c++/11.3.0/ext/string_conversions.h:41,
openal-soft>                  from /nix/store/xr6s02lgjmqcjfidslqzm63ns29j7lzg-gcc-11.3.0/include/c++/11.3.0/bits/basic_string.h:6608,
openal-soft>                  from /nix/store/xr6s02lgjmqcjfidslqzm63ns29j7lzg-gcc-11.3.0/include/c++/11.3.0/string:55,
openal-soft>                  from /nix/store/xr6s02lgjmqcjfidslqzm63ns29j7lzg-gcc-11.3.0/include/c++/11.3.0/bits/locale_classes.h:40,
openal-soft>                  from /nix/store/xr6s02lgjmqcjfidslqzm63ns29j7lzg-gcc-11.3.0/include/c++/11.3.0/bits/ios_base.h:41,
openal-soft>                  from /nix/store/xr6s02lgjmqcjfidslqzm63ns29j7lzg-gcc-11.3.0/include/c++/11.3.0/ios:42,
openal-soft>                  from /nix/store/xr6s02lgjmqcjfidslqzm63ns29j7lzg-gcc-11.3.0/include/c++/11.3.0/istream:38,
openal-soft>                  from /nix/store/xr6s02lgjmqcjfidslqzm63ns29j7lzg-gcc-11.3.0/include/c++/11.3.0/fstream:38,
openal-soft>                  from /build/source/common/alfstream.h:63,
openal-soft>                  from /build/source/common/alfstream.cpp:4:
openal-soft> /nix/store/xr6s02lgjmqcjfidslqzm63ns29j7lzg-gcc-11.3.0/include/c++/11.3.0/cstdlib:75:15: fatal error: stdlib.h: No such file or directory
openal-soft>    75 | #include_next <stdlib.h>
openal-soft>       |               ^~~~~~~~~~
openal-soft> compilation terminated.
openal-soft> make[2]: *** [CMakeFiles/common.dir/build.make:174: CMakeFiles/common.dir/common/strutils.cpp.o] Error 1
openal-soft> make[2]: *** [CMakeFiles/common.dir/build.make:90: CMakeFiles/common.dir/common/alfstream.cpp.o] Error 1
openal-soft> In file included from /nix/store/xr6s02lgjmqcjfidslqzm63ns29j7lzg-gcc-11.3.0/include/c++/11.3.0/ext/string_conversions.h:41,
openal-soft>                  from /nix/store/xr6s02lgjmqcjfidslqzm63ns29j7lzg-gcc-11.3.0/include/c++/11.3.0/bits/basic_string.h:6608,
openal-soft>                  from /nix/store/xr6s02lgjmqcjfidslqzm63ns29j7lzg-gcc-11.3.0/include/c++/11.3.0/string:55,
openal-soft>                  from /build/source/common/alstring.cpp:7:
openal-soft> /nix/store/xr6s02lgjmqcjfidslqzm63ns29j7lzg-gcc-11.3.0/include/c++/11.3.0/cstdlib:75:15: fatal error: stdlib.h: No such file or directory
openal-soft>    75 | #include_next <stdlib.h>
openal-soft>       |               ^~~~~~~~~~
openal-soft> compilation terminated.
openal-soft> make[2]: *** [CMakeFiles/common.dir/build.make:118: CMakeFiles/common.dir/common/alstring.cpp.o] Error 1
openal-soft> In file included from /nix/store/xr6s02lgjmqcjfidslqzm63ns29j7lzg-gcc-11.3.0/include/c++/11.3.0/ext/string_conversions.h:41,
openal-soft>                  from /nix/store/xr6s02lgjmqcjfidslqzm63ns29j7lzg-gcc-11.3.0/include/c++/11.3.0/bits/basic_string.h:6608,
openal-soft>                  from /nix/store/xr6s02lgjmqcjfidslqzm63ns29j7lzg-gcc-11.3.0/include/c++/11.3.0/string:55,
openal-soft>                  from /nix/store/xr6s02lgjmqcjfidslqzm63ns29j7lzg-gcc-11.3.0/include/c++/11.3.0/stdexcept:39,
openal-soft>                  from /nix/store/xr6s02lgjmqcjfidslqzm63ns29j7lzg-gcc-11.3.0/include/c++/11.3.0/system_error:41,
openal-soft>                  from /build/source/common/threads.cpp:26:
openal-soft> /nix/store/xr6s02lgjmqcjfidslqzm63ns29j7lzg-gcc-11.3.0/include/c++/11.3.0/cstdlib:75:15: fatal error: stdlib.h: No such file or directory
openal-soft>    75 | #include_next <stdlib.h>
openal-soft>       |               ^~~~~~~~~~
openal-soft> compilation terminated.
openal-soft> make[2]: *** [CMakeFiles/common.dir/build.make:188: CMakeFiles/common.dir/common/threads.cpp.o] Error 1
openal-soft> In file included from /nix/store/xr6s02lgjmqcjfidslqzm63ns29j7lzg-gcc-11.3.0/include/c++/11.3.0/bits/stl_algo.h:59,
openal-soft>                  from /nix/store/xr6s02lgjmqcjfidslqzm63ns29j7lzg-gcc-11.3.0/include/c++/11.3.0/algorithm:62,
openal-soft>                  from /build/source/common/almalloc.h:4,
openal-soft>                  from /build/source/common/ringbuffer.h:10,
openal-soft>                  from /build/source/common/ringbuffer.cpp:23:
openal-soft> /nix/store/xr6s02lgjmqcjfidslqzm63ns29j7lzg-gcc-11.3.0/include/c++/11.3.0/cstdlib:75:15: fatal error: stdlib.h: No such file or directory
openal-soft>    75 | #include_next <stdlib.h>
openal-soft>       |               ^~~~~~~~~~
openal-soft> compilation terminated.
openal-soft> make[2]: *** [CMakeFiles/common.dir/build.make:160: CMakeFiles/common.dir/common/ringbuffer.cpp.o] Error 1
openal-soft> make[1]: *** [CMakeFiles/Makefile2:108: CMakeFiles/common.dir/all] Error 2
openal-soft> make: *** [Makefile:136: all] Error 2
```
