From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_16: init
Date: Tue, 04 Apr 2023 17:24:25 +0000
Message-ID: <223282.c1496338330@nixpkgs.nixlore.dev>
In-Reply-To: <223282@nixpkgs.nixlore.dev>
References: <223282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223282#issuecomment-1496338330
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libunwind` is broken on armv7l-linux too:
```
<......................................................>
libunwind> -- Build files have been written to: /build/libunwind-src-16.0.0/runtimes/build
libunwind> cmake: enabled parallel building
libunwind> cmake: enabled parallel installing
libunwind> building
libunwind> build flags: -j1
libunwind> [1/19] Building CXX object libunwind/src/CMakeFiles/unwind_shared_objects.dir/libunwind.cpp.o
libunwind> FAILED: libunwind/src/CMakeFiles/unwind_shared_objects.dir/libunwind.cpp.o
libunwind> /nix/store/b1imbh7gwvrbl18lk7sihj7a3smmz8j3-clang-wrapper-16.0.0/bin/clang++ -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -D_LIBUNWIND_LINK_DL_LIB -D_LIBUNWIND_LINK_PTHREAD_LIB -D__STDC_CONSTANT_MACROS -D__STDC_FORMAT_MACROS -D__STDC_LIMIT_MACROS -I/build/libunwind-src-16.0.0/libunwind/include -fvisibility-inlines-hidden -Wall -Wextra -Wno-unused-parameter -Wwrite-strings -Wcast-qual -Wmissing-field-initializers -Wno-noexcept-type -Wnon-virtual-dtor -Wdelete-non-virtual-dtor -Wsuggest-override -Wno-comment -fdiagnostics-color -O3 -DNDEBUG -fPIC -Werror=return-type -W -Wall -Wchar-subscripts -Wconversion -Wmismatched-tags -Wmissing-braces -Wnewline-eof -Wno-unused-function -Wshadow -Wshorten-64-to-32 -Wsign-compare -Wsign-conversion -Wstrict-aliasing=2 -Wstrict-overflow=4 -Wunused-parameter -Wunused-variable -Wwrite-strings -Wundef -Wno-suggest-override -Wno-error -pedantic -funwind-tables -nostdinc++ -D_DEBUG -UNDEBUG -D_LIBUNWIND_IS_NATIVE_ONLY -fno-rtti -std=c++11  -fstrict-aliasing -fno-exceptions -fno-rtti -MD -MT libunwind/src/CMakeFiles/unwind_shared_objects.dir/libunwind.cpp.o -MF libunwind/src/CMakeFiles/unwind_shared_objects.dir/libunwind.cpp.o.d -o libunwind/src/CMakeFiles/unwind_shared_objects.dir/libunwind.cpp.o -c /build/libunwind-src-16.0.0/libunwind/src/libunwind.cpp
libunwind> clang-16: warning: argument unused during compilation: '-rtlib=compiler-rt' [-Wunused-command-line-argument]
libunwind> In file included from /build/libunwind-src-16.0.0/libunwind/src/libunwind.cpp:12:
libunwind> /build/libunwind-src-16.0.0/libunwind/include/libunwind.h:19:10: fatal error: 'stddef.h' file not found
libunwind> #include <stddef.h>
libunwind>          ^~~~~~~~~~
libunwind> 1 error generated.
libunwind> ninja: build stopped: subcommand failed.
error: builder for '/nix/store/n6r57sdwkz06i52yxfhk78baf6y6wyj4-libunwind-16.0.0.drv' failed with exit code 1;
```
[Full log](https://github.com/NixOS/nixpkgs/files/11151197/libunwind-16.0.0.log)
