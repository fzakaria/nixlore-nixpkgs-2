From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The NixOS SD image cannot be cross-compiled
Date: Tue, 26 Jan 2021 11:11:36 +0000
Message-ID: <106759.c767473796@nixpkgs.nixlore.dev>
In-Reply-To: <106759@nixpkgs.nixlore.dev>
References: <106759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106759#issuecomment-767473796
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross-compiling `glibc` on `aarch64` is broken:

```bash
$ nix-build channel:nixos-unstable -A pkgsCross.armv7l-hf-multiplatform.glibc
these 6 derivations will be built:
  /nix/store/3j5j5snlqidzvp8xd51g28rdna4ff5kp-glibc-2.32-25-armv7l-unknown-linux-gnueabihf.drv
  /nix/store/c1k68cb9jppl6sivc5disj3cq7g9jj8i-armv7l-unknown-linux-gnueabihf-binutils-wrapper-2.35.1.drv
  /nix/store/dbiidvkq2drm91i7sgrg540snl1igih6-armv7l-unknown-linux-gnueabihf-stage-final-gcc-debug-10.2.0.drv
  /nix/store/vpfl7h9bif24l81iksmzn4n6rcn63jg6-armv7l-unknown-linux-gnueabihf-stage-final-gcc-debug-wrapper-10.2.0.drv
  /nix/store/4jrv5a948p39q5n7jc1vaq1wy4n8v1m4-stdenv-linux.drv
  /nix/store/as1n8v21m351rlrpqf169grxr5aa4gsa-glibc-2.32-25-armv7l-unknown-linux-gnueabihf.drv
building '/nix/store/3j5j5snlqidzvp8xd51g28rdna4ff5kp-glibc-2.32-25-armv7l-unknown-linux-gnueabihf.drv'...
unpacking sources
unpacking source archive /nix/store/yl0acs9vzng0cd4qfdcgb3zpwjm034nw-glibc-2.32.tar.xz
source root is glibc-2.32
setting SOURCE_DATE_EPOCH to timestamp 1596593820 of file glibc-2.32/wctype/wctype_l.c
patching sources
applying patch /nix/store/43dy13j5z8s53xxyrl763wc14cq98ank-2.32-25.patch.gz

.........

a - elf/dl-profstub.os
a - elf/dl-libc.os
a - elf/dl-sym.os
a - elf/dl-error.os
a - elf/libc_early_init.os
a - elf/aeabi_unwind_cpp_pr1.os
a - elf/find_exidx.os
armv7l-unknown-linux-gnueabihf-gcc dl-lookup.c -c -std=gnu11 -fgnu89-inline  -g -O2 -Wall -Wwrite-strings -Wundef -Werror -fmerge-all-constants -frounding-math -fno-stack-protector -Wstrict-prototypes -Wold-style-definition -fmath-errno     -fno-stack-protector -DSTACK_PROTECTOR_LEVEL=0 -fexceptions -fasynchronous-unwind-tables  -ftls-model=initial-exec      -I../include -I/build/build/elf  -I/build/build  -I../sysdeps/unix/sysv/linux/arm/le  -I../sysdeps/unix/sysv/linux/arm  -I../sysdeps/arm/nptl  -I../sysdeps/unix/sysv/linux/include -I../sysdeps/unix/sysv/linux  -I../sysdeps/nptl  -I../sysdeps/pthread  -I../sysdeps/gnu  -I../sysdeps/unix/inet  -I../sysdeps/unix/sysv  -I../sysdeps/unix/arm  -I../sysdeps/unix  -I../sysdeps/posix  -I../sysdeps/arm/le/armv7/multiarch  -I../sysdeps/arm/armv7/multiarch  -I../sysdeps/arm/le/armv7  -I../sysdeps/arm/armv7  -I../sysdeps/arm/armv6t2  -I../sysdeps/arm/armv6  -I../sysdeps/arm/le  -I../sysdeps/arm/include -I../sysdeps/arm  -I../sysdeps/wordsize-32  -I../sysdeps/ieee754/flt-32  -I../sysdeps/ieee754/dbl-64  -I../sysdeps/ieee754  -I../sysdeps/generic  -I.. -I../libio -I. -nostdinc -isystem /nix/store/8cxq0frw1lwkfv1whzg87xz22yw7mgpk-armv7l-unknown-linux-gnueabihf-stage-static-gcc-debug-10.2.0/lib/gcc/armv7l-unknown-linux-gnueabihf/10.2.0/include -isystem /nix/store/8cxq0frw1lwkfv1whzg87xz22yw7mgpk-armv7l-unknown-linux-gnueabihf-stage-static-gcc-debug-10.2.0/lib/gcc/armv7l-unknown-linux-gnueabihf/10.2.0/include-fixed -isystem /nix/store/3wdvnp51dv9v6r56zadj150x5vbw8i7r-linux-headers-5.10.4/include -D_LIBC_REENTRANT -include /build/build/libc-modules.h -DMODULE_NAME=libc -include ../include/libc-symbols.h  -DPIC     -DTOP_NAMESPACE=glibc -o /build/build/elf/dl-lookup.o -MD -MP -MF /build/build/elf/dl-lookup.o.dt -MT /build/build/elf/dl-lookup.o
armv7l-unknown-linux-gnueabihf-gcc   -nostdlib -nostartfiles -r -o /build/build/libc_pic.os \
 -Wl,-d -Wl,--whole-archive /build/build/libc_pic.a -o /build/build/libc_pic.os
armv7l-unknown-linux-gnueabihf-gcc   -nostdlib -nostartfiles -r -o /build/build/elf/librtld.map.o -Wl,--defsym=calloc=0 -Wl,--defsym=free=0 -Wl,--defsym=malloc=0 -Wl,--defsym=realloc=0 -Wl,--defsym=__stack_chk_fail=0 -Wl,--defsym=__stack_chk_fail_local=0 \
        '-Wl,-(' /build/build/elf/dl-allobjs.os /build/build/libc_pic.a -lgcc '-Wl,-)' -Wl,-Map,/build/build/elf/librtld.mapT
/nix/store/ix71adklpdq04c8hkjks4xyiamx6la9h-armv7l-unknown-linux-gnueabihf-binutils-2.35.1/bin/armv7l-unknown-linux-gnueabihf-ld: /build/build/libc_pic.a: error adding symbols: archive has no index; run ranlib to add one
collect2: error: ld returned 1 exit status
make[2]: *** [Makefile:525: /build/build/elf/librtld.map] Error 1
make[2]: Leaving directory '/build/glibc-2.32/elf'
make[1]: *** [Makefile:470: elf/subdir_lib] Error 2
make[1]: Leaving directory '/build/glibc-2.32'
make: *** [Makefile:9: all] Error 2
error: --- Error --- nix-daemon
builder for '/nix/store/3j5j5snlqidzvp8xd51g28rdna4ff5kp-glibc-2.32-25-armv7l-unknown-linux-gnueabihf.drv' failed with exit code 2; last 10 log lines:
   -Wl,-d -Wl,--whole-archive /build/build/libc_pic.a -o /build/build/libc_pic.os
  armv7l-unknown-linux-gnueabihf-gcc   -nostdlib -nostartfiles -r -o /build/build/elf/librtld.map.o -Wl,--defsym=calloc=0 -Wl,--defsym=free=0 -Wl,--defsym=malloc=0 -Wl,--defsym=realloc=0 -Wl,--defsym=__stack_chk_fail=0 -Wl,--defsym=__stack_chk_fail_local=0 \
    '-Wl,-(' /build/build/elf/dl-allobjs.os /build/build/libc_pic.a -lgcc '-Wl,-)' -Wl,-Map,/build/build/elf/librtld.mapT
  /nix/store/ix71adklpdq04c8hkjks4xyiamx6la9h-armv7l-unknown-linux-gnueabihf-binutils-2.35.1/bin/armv7l-unknown-linux-gnueabihf-ld: /build/build/libc_pic.a: error adding symbols: archive has no index; run ranlib to add one
  collect2: error: ld returned 1 exit status
  make[2]: *** [Makefile:525: /build/build/elf/librtld.map] Error 1
  make[2]: Leaving directory '/build/glibc-2.32/elf'
  make[1]: *** [Makefile:470: elf/subdir_lib] Error 2
  make[1]: Leaving directory '/build/glibc-2.32'
  make: *** [Makefile:9: all] Error 2
error: --- Error ---------------------------------------------------- nix-build
1 dependencies of derivation '/nix/store/as1n8v21m351rlrpqf169grxr5aa4gsa-glibc-2.32-25-armv7l-unknown-linux-gnueabihf.drv' failed to build
```

I think it was broken at least starting from this evaluation: https://hydra.nixos.org/eval/1643415
Most likely because of this: https://github.com/NixOS/nixpkgs/pull/108571
