From: "3541" <3541@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_16: init
Date: Sat, 08 Apr 2023 09:18:42 +0000
Message-ID: <223282.c1500834208@nixpkgs.nixlore.dev>
In-Reply-To: <223282@nixpkgs.nixlore.dev>
References: <223282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223282#issuecomment-1500834208
X-GitHub-Login: 3541
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `libunwind` is broken on armv7l-linux too:
>
> ```
> <......................................................>
> libunwind> -- Build files have been written to: /build/libunwind-src-16.0.0/runtimes/build
> libunwind> cmake: enabled parallel building
> libunwind> cmake: enabled parallel installing
> libunwind> building
> libunwind> build flags: -j1
> libunwind> [1/19] Building CXX object libunwind/src/CMakeFiles/unwind_shared_objects.dir/libunwind.cpp.o
> libunwind> FAILED: libunwind/src/CMakeFiles/unwind_shared_objects.dir/libunwind.cpp.o
> libunwind> /nix/store/b1imbh7gwvrbl18lk7sihj7a3smmz8j3-clang-wrapper-16.0.0/bin/clang++ -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -D_LIBUNWIND_LINK_DL_LIB -D_LIBUNWIND_LINK_PTHREAD_LIB -D__STDC_CONSTANT_MACROS -D__STDC_FORMAT_MACROS -D__STDC_LIMIT_MACROS -I/build/libunwind-src-16.0.0/libunwind/include -fvisibility-inlines-hidden -Wall -Wextra -Wno-unused-parameter -Wwrite-strings -Wcast-qual -Wmissing-field-initializers -Wno-noexcept-type -Wnon-virtual-dtor -Wdelete-non-virtual-dtor -Wsuggest-override -Wno-comment -fdiagnostics-color -O3 -DNDEBUG -fPIC -Werror=return-type -W -Wall -Wchar-subscripts -Wconversion -Wmismatched-tags -Wmissing-braces -Wnewline-eof -Wno-unused-function -Wshadow -Wshorten-64-to-32 -Wsign-compare -Wsign-conversion -Wstrict-aliasing=2 -Wstrict-overflow=4 -Wunused-parameter -Wunused-variable -Wwrite-strings -Wundef -Wno-suggest-override -Wno-error -pedantic -funwind-tables -nostdinc++ -D_DEBUG -UNDEBUG -D_LIBUNWIND_IS_NATIVE_ONLY -fno-rtti -std=c++11  -fstrict-aliasing -fno-exceptions -fno-rtti -MD -MT libunwind/src/CMakeFiles/unwind_shared_objects.dir/libunwind.cpp.o -MF libunwind/src/CMakeFiles/unwind_shared_objects.dir/libunwind.cpp.o.d -o libunwind/src/CMakeFiles/unwind_shared_objects.dir/libunwind.cpp.o -c /build/libunwind-src-16.0.0/libunwind/src/libunwind.cpp
> libunwind> clang-16: warning: argument unused during compilation: '-rtlib=compiler-rt' [-Wunused-command-line-argument]
> libunwind> In file included from /build/libunwind-src-16.0.0/libunwind/src/libunwind.cpp:12:
> libunwind> /build/libunwind-src-16.0.0/libunwind/include/libunwind.h:19:10: fatal error: 'stddef.h' file not found
> libunwind> #include <stddef.h>
> libunwind>          ^~~~~~~~~~
> libunwind> 1 error generated.
> libunwind> ninja: build stopped: subcommand failed.
> error: builder for '/nix/store/n6r57sdwkz06i52yxfhk78baf6y6wyj4-libunwind-16.0.0.drv' failed with exit code 1;
> ```
>
> [Full log](https://github.com/NixOS/nixpkgs/files/11151197/libunwind-16.0.0.log)

I think it's just because the `clang-lib` include directory is now at `lib/clang/16/include`, not `lib/clang/16.0.0/include`, meaning the symlink in `resource-root` no longer points to the right place. I was able to get it to build (on `amd64`) with this:
```patch
diff --git a/pkgs/development/compilers/llvm/16/default.nix b/pkgs/development/compilers/llvm/16/default.nix
index 17074a37b2b..a7b6c18982e 100644
--- a/pkgs/development/compilers/llvm/16/default.nix
+++ b/pkgs/development/compilers/llvm/16/default.nix
@@ -102,10 +102,11 @@ in let

   tools = lib.makeExtensible (tools: let
     callPackage = newScope (tools // { inherit stdenv cmake ninja libxml2 python3 release_version version monorepoSrc buildLlvmTools; });
+    major = lib.versions.major release_version;
     mkExtraBuildCommands0 = cc: ''
       rsrc="$out/resource-root"
       mkdir "$rsrc"
-      ln -s "${cc.lib}/lib/clang/${release_version}/include" "$rsrc"
+      ln -s "${cc.lib}/lib/clang/${major}/include" "$rsrc"
       echo "-resource-dir=$rsrc" >> $out/nix-support/cc-cflags
     '';
     mkExtraBuildCommands = cc: mkExtraBuildCommands0 cc + ''
```
But I'm not sure whether that's actually the right solution.
