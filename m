From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc13, gccgo13, gfortran13, gnat13: init at 13.1.0
Date: Thu, 27 Apr 2023 09:22:57 +0000
Message-ID: <228388.c1525243391@nixpkgs.nixlore.dev>
In-Reply-To: <228388@nixpkgs.nixlore.dev>
References: <228388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228388#issuecomment-1525243391
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built on:
- [x] `powerpc64le-linux`

But:
- Not much luck with cross compiling to just about anything :frowning_face: failures in `libgcc` for `aarch64` and `mips*` hostPlatforms:

```
gcc-aarch64-unknown-linux-gnu> aarch64-unknown-linux-gnu-gcc -O2 -I/nix/store/xgmi380m3z0bq4jjs2yskzmjz50slxjs-glibc-aarch64-unknown-linux-gnu-2.37-8-dev/include -B/nix/store/sv81rcxz0grghyrffjy362c3v14lsd8v-glibc-aarch64-unknown-linux-gnu-2.37-8/lib/ -idirafter /nix/store/xgmi380m3z0bq4jjs2yskzmjz50slxjs-glibc-aarch64-unknown-linux-gnu-2.37-8-dev/include -idirafter /nix/store/dwifmlf7z03dj9axsjm9w7qblyiry939-aarch64-unknown-linux-gnu-stage-final-gcc-12.2.0/lib/gcc/aarch64-unknown-linux-gnu/12.2.0/include-fixed -Wl,-rpath,/nix/store/1sqgwsp628vsrmpz6c7idbrbxp2hn1z0-gcc-aarch64-unknown-linux-gnu-13.1.0-lib/lib -Wl,-L/nix/store/sv81rcxz0grghyrffjy362c3v14lsd8v-glibc-aarch64-unknown-linux-gnu-2.37-8/lib -Wl,-rpath -Wl,/nix/store/sv81rcxz0grghyrffjy362c3v14lsd8v-glibc-aarch64-unknown-linux-gnu-2.37-8/lib -Wl,-dynamic-linker=/nix/store/sv81rcxz0grghyrffjy362c3v14lsd8v-glibc-aarch64-unknown-linux-gnu-2.37-8/lib/ld-linux-aarch64.so.1 --sysroot=/   -O2 -I/nix/store/xgmi380m3z0bq4jjs2yskzmjz50slxjs-glibc-aarch64-unknown-linux-gnu-2.37-8-dev/include -B/nix/store/sv81rcxz0grghyrffjy362c3v14lsd8v-glibc-aarch64-unknown-linux-gnu-2.37-8/lib/ -idirafter /nix/store/xgmi380m3z0bq4jjs2yskzmjz50slxjs-glibc-aarch64-unknown-linux-gnu-2.37-8-dev/include -idirafter /nix/store/dwifmlf7z03dj9axsjm9w7qblyiry939-aarch64-unknown-linux-gnu-stage-final-gcc-12.2.0/lib/gcc/aarch64-unknown-linux-gnu/12.2.0/include-fixed -Wl,-rpath,/nix/store/1sqgwsp628vsrmpz6c7idbrbxp2hn1z0-gcc-aarch64-unknown-linux-gnu-13.1.0-lib/lib -Wl,-L/nix/store/sv81rcxz0grghyrffjy362c3v14lsd8v-glibc-aarch64-unknown-linux-gnu-2.37-8/lib -Wl,-rpath -Wl,/nix/store/sv81rcxz0grghyrffjy362c3v14lsd8v-glibc-aarch64-unknown-linux-gnu-2.37-8/lib -Wl,-dynamic-linker=/nix/store/sv81rcxz0grghyrffjy362c3v14lsd8v-glibc-aarch64-unknown-linux-gnu-2.37-8/lib/ld-linux-aarch64.so.1 -O2  -O2 -I/nix/store/xgmi380m3z0bq4jjs2yskzmjz50slxjs-glibc-aarch64-unknown-linux-gnu-2.37-8-dev/include -B/nix/store/sv81rcxz0grghyrffjy362c3v14lsd8v-glibc-aarch64-unknown-linux-gnu-2.37-8/lib/ -idirafter /nix/store/xgmi380m3z0bq4jjs2yskzmjz50slxjs-glibc-aarch64-unknown-linux-gnu-2.37-8-dev/include -idirafter /nix/store/dwifmlf7z03dj9axsjm9w7qblyiry939-aarch64-unknown-linux-gnu-stage-final-gcc-12.2.0/lib/gcc/aarch64-unknown-linux-gnu/12.2.0/include-fixed -Wl,-rpath,/nix/store/1sqgwsp628vsrmpz6c7idbrbxp2hn1z0-gcc-aarch64-unknown-linux-gnu-13.1.0-lib/lib -Wl,-L/nix/store/sv81rcxz0grghyrffjy362c3v14lsd8v-glibc-aarch64-unknown-linux-gnu-2.37-8/lib -Wl,-rpath -Wl,/nix/store/sv81rcxz0grghyrffjy362c3v14lsd8v-glibc-aarch64-unknown-linux-gnu-2.37-8/lib -Wl,-dynamic-linker=/nix/store/sv81rcxz0grghyrffjy362c3v14lsd8v-glibc-aarch64-unknown-linux-gnu-2.37-8/lib/ld-linux-aarch64.so.1 -DIN_GCC    -W -Wall -Wno-narrowing -Wwrite-strings -Wcast-qual -Wstrict-prototypes -Wmissing-prototypes -Wold-style-definition  -isystem ./include  -fPIC -g -DIN_LIBGCC2 -fbuilding-libgcc -fno-stack-protector  -fPIC -I. -I. -I../.././gcc -I../../../gcc-13.1.0/libgcc -I../../../gcc-13.1.0/libgcc/. -I../../../gcc-13.1.0/libgcc/../gcc -I../../../gcc-13.1.0/libgcc/../include  -DHAVE_CC_TLS  -Wno-missing-prototypes -Wno-type-limits  -o floattibf.o -MT floattibf.o -MD -MP -MF floattibf.dep  -c ../../../gcc-13.1.0/libgcc/soft-fp/floattibf.c -fvisibility=hidden -DHIDE_EXPORTS
gcc-aarch64-unknown-linux-gnu> In file included from ../../../gcc-13.1.0/libgcc/soft-fp/extendbfsf2.c:31:
gcc-aarch64-unknown-linux-gnu> ../../../gcc-13.1.0/libgcc/soft-fp/brain.h:62:1: error: unable to emulate 'BF'
gcc-aarch64-unknown-linux-gnu>    62 | typedef float BFtype __attribute__ ((mode (BF)));
gcc-aarch64-unknown-linux-gnu>       | ^~~~~~~
gcc-aarch64-unknown-linux-gnu> make[2]: *** [../../../gcc-13.1.0/libgcc/shared-object.mk:14: extendbfsf2.o] Error 1
gcc-aarch64-unknown-linux-gnu> make[2]: *** Waiting for unfinished jobs....
gcc-aarch64-unknown-linux-gnu> In file included from ../../../gcc-13.1.0/libgcc/soft-fp/trunctfbf2.c:30:
gcc-aarch64-unknown-linux-gnu> ../../../gcc-13.1.0/libgcc/soft-fp/brain.h:62:1: error: unable to emulate 'BF'
gcc-aarch64-unknown-linux-gnu>    62 | typedef float BFtype __attribute__ ((mode (BF)));
gcc-aarch64-unknown-linux-gnu>       | ^~~~~~~
gcc-aarch64-unknown-linux-gnu> In file included from ../../../gcc-13.1.0/libgcc/soft-fp/truncsfbf2.c:30:
gcc-aarch64-unknown-linux-gnu> ../../../gcc-13.1.0/libgcc/soft-fp/brain.h:62:1: error: unable to emulate 'BF'
gcc-aarch64-unknown-linux-gnu>    62 | typedef float BFtype __attribute__ ((mode (BF)));
gcc-aarch64-unknown-linux-gnu>       | ^~~~~~~
gcc-aarch64-unknown-linux-gnu> In file included from ../../../gcc-13.1.0/libgcc/soft-fp/trunchfbf2.c:30:
gcc-aarch64-unknown-linux-gnu> ../../../gcc-13.1.0/libgcc/soft-fp/brain.h:62:1: error: unable to emulate 'BF'
gcc-aarch64-unknown-linux-gnu>    62 | typedef float BFtype __attribute__ ((mode (BF)));
gcc-aarch64-unknown-linux-gnu>       | ^~~~~~~
gcc-aarch64-unknown-linux-gnu> In file included from ../../../gcc-13.1.0/libgcc/soft-fp/truncdfbf2.c:30:
gcc-aarch64-unknown-linux-gnu> ../../../gcc-13.1.0/libgcc/soft-fp/brain.h:62:1: error: unable to emulate 'BF'
gcc-aarch64-unknown-linux-gnu>    62 | typedef float BFtype __attribute__ ((mode (BF)));
gcc-aarch64-unknown-linux-gnu>       | ^~~~~~~
gcc-aarch64-unknown-linux-gnu> make[2]: *** [../../../gcc-13.1.0/libgcc/shared-object.mk:14: trunctfbf2.o] Error 1
gcc-aarch64-unknown-linux-gnu> make[2]: *** [../../../gcc-13.1.0/libgcc/shared-object.mk:14: truncsfbf2.o] Error 1
gcc-aarch64-unknown-linux-gnu> make[2]: *** [../../../gcc-13.1.0/libgcc/shared-object.mk:14: truncdfbf2.o] Error 1
gcc-aarch64-unknown-linux-gnu> make[2]: *** [../../../gcc-13.1.0/libgcc/shared-object.mk:14: trunchfbf2.o] Error 1
gcc-aarch64-unknown-linux-gnu> In file included from ../../../gcc-13.1.0/libgcc/soft-fp/floatdibf.c:30:
gcc-aarch64-unknown-linux-gnu> ../../../gcc-13.1.0/libgcc/soft-fp/brain.h:62:1: error: unable to emulate 'BF'
gcc-aarch64-unknown-linux-gnu>    62 | typedef float BFtype __attribute__ ((mode (BF)));
gcc-aarch64-unknown-linux-gnu>       | ^~~~~~~
gcc-aarch64-unknown-linux-gnu> In file included from ../../../gcc-13.1.0/libgcc/soft-fp/floatundibf.c:30:
gcc-aarch64-unknown-linux-gnu> ../../../gcc-13.1.0/libgcc/soft-fp/brain.h:62:1: error: unable to emulate 'BF'
gcc-aarch64-unknown-linux-gnu>    62 | typedef float BFtype __attribute__ ((mode (BF)));
gcc-aarch64-unknown-linux-gnu>       | ^~~~~~~
gcc-aarch64-unknown-linux-gnu> make[2]: *** [../../../gcc-13.1.0/libgcc/shared-object.mk:14: floatdibf.o] Error 1
gcc-aarch64-unknown-linux-gnu> make[2]: *** [../../../gcc-13.1.0/libgcc/shared-object.mk:14: floatundibf.o] Error 1
gcc-aarch64-unknown-linux-gnu> In file included from ../../../gcc-13.1.0/libgcc/soft-fp/floattibf.c:30:
gcc-aarch64-unknown-linux-gnu> ../../../gcc-13.1.0/libgcc/soft-fp/brain.h:62:1: error: unable to emulate 'BF'
gcc-aarch64-unknown-linux-gnu>    62 | typedef float BFtype __attribute__ ((mode (BF)));
gcc-aarch64-unknown-linux-gnu>       | ^~~~~~~
gcc-aarch64-unknown-linux-gnu> make[2]: *** [../../../gcc-13.1.0/libgcc/shared-object.mk:14: floattibf.o] Error 1
gcc-aarch64-unknown-linux-gnu> make[2]: Leaving directory '/build/build/aarch64-unknown-linux-gnu/libgcc'
gcc-aarch64-unknown-linux-gnu> make[1]: *** [Makefile:14026: all-target-libgcc] Error 2
gcc-aarch64-unknown-linux-gnu> make[1]: Leaving directory '/build/build'
gcc-aarch64-unknown-linux-gnu> make: *** [Makefile:1040: all] Error 2
```
