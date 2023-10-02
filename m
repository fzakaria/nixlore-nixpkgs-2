From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: init
Date: Mon, 02 Oct 2023 17:27:34 +0000
Message-ID: <258614.c1743448851@nixpkgs.nixlore.dev>
In-Reply-To: <258614@nixpkgs.nixlore.dev>
References: <258614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258614#issuecomment-1743448851
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far, this is what I've gotten. Anything that isn't mentioned with an error is because I wasn't able to compile due to a dependency error.

## Builds & Works

- llvm
- clang
- compiler-rt
- openmp
- lld

## Broken
- libunwind
- libcxxabi
- libcxx
- lldb

### libunwind
```
       last 10 log lines:
       > 1 error generated.
       > [12/19] Building CXX object libunwind/src/CMakeFiles/unwind_static_objects.dir/libunwind.cpp.o
       > FAILED: libunwind/src/CMakeFiles/unwind_static_objects.dir/libunwind.cpp.o
       > /nix/store/6pc02mwflca13bhcr7wks65cvrhxfrpd-clang-wrapper-17.0.1/bin/clang++ -D_LIBCPP_HAS_NO_PRAGMA_SYSTEM_HEADER -D_LIBUNWIND_LINK_DL_LIB -D_LIBUNWIND_LINK_PTHREAD_LIB -D__STDC_CONSTANT_MACROS -D__STDC_FORMAT_MACROS -D__STDC_LIMIT_MACROS -I/build/libunwind-src-17.0.1/libunwind/include -fvisibility-inlines-hidden -Werror=date-time -Werror=unguarded-availability-new -Wall -Wextra -Wno-unused-parameter -Wwrite-strings -Wcast-qual -Wmissing-field-initializers -Wimplicit-fallthrough -Wcovered-switch-default -Wno-noexcept-type -Wnon-virtual-dtor -Wdelete-non-virtual-dtor -Wsuggest-override -Wstring-conversion -Wmisleading-indentation -Wctad-maybe-unsupported -fdiagnostics-color -ffunction-sections -fdata-sections -O3 -DNDEBUG -std=c++11 -Werror=return-type -funwind-tables -nostdinc++ -D_DEBUG -UNDEBUG -D_LIBUNWIND_IS_NATIVE_ONLY -Wall -Wextra -Wnewline-eof -Wshadow -Wwrite-strings -Wno-unused-parameter -Wno-long-long -Werror=return-type -Wextra-semi -Wundef -Wunused-template -Wformat-nonliteral -Wno-user-defined-literals -Wno-covered-switch-default -Wno-suggest-override -Wno-error -pedantic -fno-rtti  -fstrict-aliasing -fno-exceptions -fno-rtti -MD -MT libunwind/src/CMakeFiles/unwind_static_objects.dir/libunwind.cpp.o -MF libunwind/src/CMakeFiles/unwind_static_objects.dir/libunwind.cpp.o.d -o libunwind/src/CMakeFiles/unwind_static_objects.dir/libunwind.cpp.o -c /build/libunwind-src-17.0.1/libunwind/src/libunwind.cpp
       > In file included from /build/libunwind-src-17.0.1/libunwind/src/libunwind.cpp:12:
       > /build/libunwind-src-17.0.1/libunwind/include/libunwind.h:19:10: fatal error: 'stddef.h' file not found
       >    19 | #include <stddef.h>
       >       |          ^~~~~~~~~~
       > 1 error generated.
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/wkc3pvlhd7ll2mi1645pn6nzjjlima7d-libunwind-17.0.1.drv'.
```
### lldb
Tried using the git version of the resource patch, failed to apply so the patch may need to be updated.
```
       last 10 log lines:
       > -- Performing Test CXX_SUPPORTS_VLA_EXTENSION
       > -- Performing Test CXX_SUPPORTS_VLA_EXTENSION - Failed
       > -- LLDB version: 17.0.1
       > CMake Error at cmake/modules/LLDBConfig.cmake:306 (message):
       >   Expected directory for clang-resource headers not found:
       > Call Stack (most recent call first):
       >   CMakeLists.txt:37 (include)
       >
       >
       > -- Configuring incomplete, errors occurred!
       For full logs, run 'nix log /nix/store/q3rssicvjgr4ky84d42afmjbyxl18l05-lldb-17.0.1.drv'.
```
