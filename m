From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Coreboot Toolchain fails to Build (gnat broken?)
Date: Tue, 16 Aug 2022 17:31:55 +0000
Message-ID: <174982.c1216942317@nixpkgs.nixlore.dev>
In-Reply-To: <174982@nixpkgs.nixlore.dev>
References: <174982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174982#issuecomment-1216942317
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was fixed, but now coreboot-toolchain is broken again due to a broken gnat11 build.

```
$ /nix/store/a4dvmfc4aqvviq78ixg7kydyy6sj5fmk-gnat-11.3.0.drv
...
gnatbind -nostdinc -I- -I. -Iada/generated -Iada -Iada/gcc-interface -I../../gcc-11.3.0/gcc/ada -I../../gcc-11.3.0/gcc/ada/gcc-interface -Iada/libgnat -I../../gcc-11.3.0/gcc/ada/libgnat -o b_gnat1.adb -n ada/gnat1drv.ali
g++ -std=c++11   -g -DIN_GCC     -fno-exceptions -fno-rtti -fasynchronous-unwind-tables -W -Wall -Wno-narrowing -Wwrite-strings -Wcast-qual -Wno-error=format-diag -Wno-format -Wmissing-format-attribute -Woverloaded-virtual -pedantic -Wno-long-long -Wno-variadic-macros -Wno-overlength-strings -fno-common  -DHAVE_CONFIG_H  -DGENERATOR_FILE -static-libstdc++ -static-libgcc  -o build/genpreds \
    build/genpreds.o build/rtl.o build/read-rtl.o build/ggc-none.o build/vec.o build/min-insn-modes.o build/gensupport.o build/print-rtl.o build/hash-table.o build/sort.o build/read-md.o build/errors.o ../build-x86_64-unknown-linux-gnu/libiberty/libiberty.a
g++ -std=c++11   -g -DIN_GCC     -fno-exceptions -fno-rtti -fasynchronous-unwind-tables -W -Wall -Wno-narrowing -Wwrite-strings -Wcast-qual -Wno-error=format-diag -Wno-format -Wmissing-format-attribute -Woverloaded-virtual -pedantic -Wno-long-long -Wno-variadic-macros -Wno-overlength-strings -fno-common  -DHAVE_CONFIG_H  -DGENERATOR_FILE -static-libstdc++ -static-libgcc  -o build/genflags \
    build/genflags.o build/rtl.o build/read-rtl.o build/ggc-none.o build/vec.o build/min-insn-modes.o build/gensupport.o build/print-rtl.o build/hash-table.o build/sort.o build/read-md.o build/errors.o ../build-x86_64-unknown-linux-gnu/libiberty/libiberty.a
error: "s-aotase.adb" must be compiled
error: ("/nix/store/wq6f3cxqzip6gv6c9s4za9z48af5sxj8-gnatboot-12.1.0-2/lib/gcc/x86_64-pc-linux-gnu/12.1.0/adalib/s-aotase.ali" is obsolete and read-only)
error: "s-atoope.ads" must be compiled
error: ("/nix/store/wq6f3cxqzip6gv6c9s4za9z48af5sxj8-gnatboot-12.1.0-2/lib/gcc/x86_64-pc-linux-gnu/12.1.0/adalib/s-atoope.ali" is obsolete and read-only)
error: "s-atopri.adb" must be compiled
error: ("/nix/store/wq6f3cxqzip6gv6c9s4za9z48af5sxj8-gnatboot-12.1.0-2/lib/gcc/x86_64-pc-linux-gnu/12.1.0/adalib/s-atopri.ali" is obsolete and read-only)
error: "i-c.adb" must be compiled
error: ("/nix/store/wq6f3cxqzip6gv6c9s4za9z48af5sxj8-gnatboot-12.1.0-2/lib/gcc/x86_64-pc-linux-gnu/12.1.0/adalib/i-c.ali" is obsolete and read-only)
make[3]: *** [../../gcc-11.3.0/gcc/ada/gcc-interface/Make-lang.in:1014: ada/b_gnat1.adb] Error 5
make[3]: *** Waiting for unfinished jobs....
rm gcc.pod
make[3]: Leaving directory '/build/build/gcc'
make[2]: *** [Makefile:4791: all-stage1-gcc] Error 2
make[2]: Leaving directory '/build/build'
make[1]: *** [Makefile:24626: stage1-bubble] Error 2
make[1]: Leaving directory '/build/build'
make: *** [Makefile:24963: bootstrap] Error 2
```
