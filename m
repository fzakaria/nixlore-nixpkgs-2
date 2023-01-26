From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Thu, 26 Jan 2023 09:38:21 +0000
Message-ID: <212328.rc1087608331@nixpkgs.nixlore.dev>
In-Reply-To: <212328@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#discussion_r1087608331
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flutter-engine/package.nix b/pkgs/development/libraries/flutter-engine/package.nix
> @@ -0,0 +1,417 @@
> [...]
> +                --target-dir $runtimeMode \
> +                --target-os ${targetOS} \
> +                ${optionalString args'.enableFontconfig "--enable-fontconfig"} \
> +                ${optionalString (targetOS != "wasm") "--${targetOS}-cpu ${targetCPU}"} \
> +                ''${configureFlags[@]}
> +            '';
> +
> +            buildPhase = ''

> Haven't found a solution to fixing the missing linked libraries
> 
> ```
> $ ldd result/lib/flutter/out/debug/libflutter_engine.so
> 	linux-vdso.so.1 (0x00007ffc45f23000)
> 	libm.so.6 => /nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib/libm.so.6 (0x00007fec9fdab000)
> 	libc.so.6 => /nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib/libc.so.6 (0x00007fec9fba2000)
> 	/nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib64/ld-linux-x86-64.so.2 (0x00007feca2136000)
> $ ldd result/lib/flutter/out/debug/libflutter_linux_gtk.so
> 	linux-vdso.so.1 (0x00007ffc2c3e6000)
> 	libgtk-3.so.0 => not found
> 	libgdk-3.so.0 => not found
> 	libatk-1.0.so.0 => not found
> 	libgio-2.0.so.0 => not found
> 	libgobject-2.0.so.0 => not found
> 	libglib-2.0.so.0 => not found
> 	libepoxy.so.0 => not found
> 	libm.so.6 => /nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib/libm.so.6 (0x00007f15dcc2c000)
> 	libc.so.6 => /nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib/libc.so.6 (0x00007f15dca23000)
> 	/nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib64/ld-linux-x86-64.so.2 (0x00007f15deffc000)
> ```


```
Building flutter_gtk
[1/108] STAMP obj/flutter/shell/platform/embedder/embedder_as_internal_library.inputdeps.stamp
[2/108] CXX obj/flutter/shell/platform/linux/flutter_linux_sources.fl_binary_codec.o
[3/108] CXX obj/flutter/shell/platform/linux/flutter_linux_sources.fl_message_codec.o
...
[103/108] CXX obj/flutter/shell/platform/embedder/embedder_as_internal_library.embedder.o
[104/108] STAMP obj/flutter/shell/platform/embedder/embedder_as_internal_library.stamp
[105/108] STAMP obj/flutter/shell/platform/linux/flutter_linux.stamp
[106/108] SOLINK ./libflutter_linux_gtk.so
[107/108] ACTION //flutter/shell/platform/linux:flutter_gtk(//build/toolchain/linux:clang_x64)
[108/108] STAMP obj/flutter/shell/platform/linux/flutter_gtk.stamp
```

debugging with `ninjaFlags = "-v";`

> [106/108] ../../../../../../../build/flutter-engine-src-3.3.7/src/buildtools/linux-x64/clang/bin/clang++ -shared -Wl,-rpath,\$ORIGIN -Wl,--fatal-warnings -m64 -fPIC -Wl,-z,noexecstack -Wl,-z,now -Wl,-z,relro -Wl,-z,defs -pthread --sysroot=/nix/store/2xzzjvz2vmyqwksnhpkbf2barb9vh3ck-flutter-engine-toolchain-3.3.7  -Wl,-O2 -Wl,--gc-sections -Wl,--as-needed -L/nix/store/2xzzjvz2vmyqwksnhpkbf2barb9vh3ck-flutter-engine-toolchain-3.3.7/nix/store/y1aclp0z9mqpbw206d4ljvwmmq28068g-gtk+3-3.24.35/lib -L/nix/store/2xzzjvz2vmyqwksnhpkbf2barb9vh3ck-flutter-engine-toolchain-3.3.7/nix/store/x96fmh5ydff1yh2x3sl44dd6bwp0ncap-pango-1.50.12/lib -L/nix/store/2xzzjvz2vmyqwksnhpkbf2barb9vh3ck-flutter-engine-toolchain-3.3.7/nix/store/l9n8ads724d5ql0fya9vrys3wq79zcys-harfbuzz-6.0.0/lib -L/nix/store/2xzzjvz2vmyqwksnhpkbf2barb9vh3ck-flutter-engine-toolchain-3.3.7/nix/store/qwn7q1scja4kbgdfrdjxyccz7ll03ig5-at-spi2-core-2.46.0/lib -L/nix/store/2xzzjvz2vmyqwksnhpkbf2barb9vh3ck-flutter-engine-toolchain-3.3.7/nix/store/rqa3gvj23srnjmiydwhwqw9z7qk1rjlq-cairo-1.16.0/lib -L/nix/store/2xzzjvz2vmyqwksnhpkbf2barb9vh3ck-flutter-engine-toolchain-3.3.7/nix/store/7ncncvnr864iangwbvbgbanx1r6wpf79-gdk-pixbuf-2.42.10/lib -L/nix/store/2xzzjvz2vmyqwksnhpkbf2barb9vh3ck-flutter-engine-toolchain-3.3.7/nix/store/i4dqcpppyyq5yqcvw95mv5s11yfyy8pf-glib-2.74.3/lib -L/nix/store/2xzzjvz2vmyqwksnhpkbf2barb9vh3ck-flutter-engine-toolchain-3.3.7/nix/store/pnvm87x9h3qg17njdfh4izbjrl1clpjb-libepoxy-1.5.10/lib  -o ./libflutter_linux_gtk.so -Wl,--build-id=sha1 -Wl,-soname=libflutter_linux_gtk.so @./libflutter_linux_gtk.so.rsp && { ../../../../../../../build/flutter-engine-src-3.3.7/src/buildtools/linux-x64/clang/bin/llvm-readelf -d ./libflutter_linux_gtk.so | grep SONAME ; ../../../../../../../build/flutter-engine-src-3.3.7/src/buildtools/linux-x64/clang/bin/llvm-nm -gD -f posix ./libflutter_linux_gtk.so | cut -f1-2 -d' '; } > ./libflutter_linux_gtk.so.tmp && if ! cmp -s ./libflutter_linux_gtk.so.tmp ./libflutter_linux_gtk.so.TOC; then mv ./libflutter_linux_gtk.so.tmp ./libflutter_linux_gtk.so.TOC; fi && mkdir -p ./lib.unstripped && cp ./libflutter_linux_gtk.so ./lib.unstripped/ && ../../../../../../../build/flutter-engine-src-3.3.7/src/buildtools/linux-x64/clang/bin/llvm-objcopy --strip-all ./lib.unstripped/./libflutter_linux_gtk.so ./libflutter_linux_gtk.so

libgtk-3.so.0 should be found in

```
ls /nix/store/2xzzjvz2vmyqwksnhpkbf2barb9vh3ck-flutter-engine-toolchain-3.3.7/nix/store/y1aclp0z9mqpbw206d4ljvwmmq28068g-gtk+3-3.24.35/lib
girepository-1.0    libgailutil-3.so.0.0.0  libgtk-3.so
gtk-3.0             libgdk-3.so             libgtk-3.so.0
libgailutil-3.so    libgdk-3.so.0           libgtk-3.so.0.2404.31
libgailutil-3.so.0  libgdk-3.so.0.2404.31
```

so ... linker-flags are missing?
should be `clang++ -lgtk-3 -lgdk-3` etc
