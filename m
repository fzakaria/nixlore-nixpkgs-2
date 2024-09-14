From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gforth: fix cross-compilation
Date: Sat, 14 Sep 2024 18:46:50 +0000
Message-ID: <104778.c2351102914@nixpkgs.nixlore.dev>
In-Reply-To: <104778@nixpkgs.nixlore.dev>
References: <104778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104778#issuecomment-2351102914
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Artturin how would I set `mode=compile` for libtool?

Just `substituteInPlace`

with https://github.com/NixOS/nixpkgs/pull/341882 the build gets past that without `=compile`, then there will be execute errors which need something like this probably but only that didn't work so needs more replacements
```
postPatch = lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
  substituteInPlace unix/Makefile.in \
    --replace './$@x -gforth > $@' '${stdenv.hostPlatform.emulator buildPackages} ./$@x -gforth > $@'
'';
```
```
gforth-aarch64-unknown-linux-gnu> /build/source/lib/gforth/0.7.9_20230518/arm64/libcc-named/libgflibffi.so:
gforth-aarch64-unknown-linux-gnu> file not found
gforth-aarch64-unknown-linux-gnu> in file included from *the terminal*:0:-4745375:
gforth-aarch64-unknown-linux-gnu> in file included from *the terminal*:-1:1:
gforth-aarch64-unknown-linux-gnu> unix/libffi.fs:147:1: error: open-lib failed
gforth-aarch64-unknown-linux-gnu> >>>end-c-library<<<
gforth-aarch64-unknown-linux-gnu> Backtrace:
gforth-aarch64-unknown-linux-gnu> libcc.fs:901:29:                         0 $7FFFF7468268 throw
gforth-aarch64-unknown-linux-gnu> libcc.fs:1125:5:                         1 $7FFFF7469A60 compile-wrapper-function1
gforth-aarch64-unknown-linux-gnu> make: [Makefile:1011: lib/gforth/0.7.9_20230518/arm64/libcc-named/libgflibffi.la] Error 236 (ignored)
gforth-aarch64-unknown-linux-gnu> touch -c lib/gforth/0.7.9_20230518/arm64/libcc-named/libgflibffi.la
gforth-aarch64-unknown-linux-gnu> ./libforth /nix/store/bcd1gggx1pxbjfxzbpmhgh4xr16daz2l-gforth-aarch64-unknown-linux-gnu-0.7.9_20230518/lib/gforth/0.7.9_20230518/arm64/libcc-named unix/cstr.fs -e bye
gforth-aarch64-unknown-linux-gnu> /build/source/lib/gforth/0.7.9_20230518/arm64/libcc-named/libgfcstr.so:
gforth-aarch64-unknown-linux-gnu> file not found
gforth-aarch64-unknown-linux-gnu> in file included from *the terminal*:0:-4745375:
gforth-aarch64-unknown-linux-gnu> in file included from *the terminal*:-1:1:
gforth-aarch64-unknown-linux-gnu> unix/cstr.fs:24:1: error: open-lib failed
gforth-aarch64-unknown-linux-gnu> >>>end-c-library<<<
gforth-aarch64-unknown-linux-gnu> Backtrace:
gforth-aarch64-unknown-linux-gnu> libcc.fs:901:29:                         0 $7FFFF7468268 throw
gforth-aarch64-unknown-linux-gnu> libcc.fs:1125:5:                         1 $7FFFF7469A60 compile-wrapper-function1
gforth-aarch64-unknown-linux-gnu> make: [Makefile:1011: lib/gforth/0.7.9_20230518/arm64/libcc-named/libgfcstr.la] Error 236 (ignored)
gforth-aarch64-unknown-linux-gnu> touch -c lib/gforth/0.7.9_20230518/arm64/libcc-named/libgfcstr.la
gforth-aarch64-unknown-linux-gnu> ./libforth /nix/store/bcd1gggx1pxbjfxzbpmhgh4xr16daz2l-gforth-aarch64-unknown-linux-gnu-0.7.9_20230518/lib/gforth/0.7.9_20230518/arm64/libcc-named unix/libc.fs -e bye
gforth-aarch64-unknown-linux-gnu> /build/source/lib/gforth/0.7.9_20230518/arm64/libcc-named/libc.c: In function 'gforth_c_ioctl_nua_n':
gforth-aarch64-unknown-linux-gnu> /build/source/lib/gforth/0.7.9_20230518/arm64/libcc-named/libc.c:115:12: warning: implicit declaration of function 'ioctl' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
gforth-aarch64-unknown-linux-gnu>   115 |   x.spx[2]=ioctl(x.spx[2],x.spx[1],(void *)(x.spx[0]));
gforth-aarch64-unknown-linux-gnu>       |            ^~~~~
gforth-aarch64-unknown-linux-gnu> /build/source/lib/gforth/0.7.9_20230518/arm64/libcc-named/libgflibc.so:
gforth-aarch64-unknown-linux-gnu> file not found
gforth-aarch64-unknown-linux-gnu> in file included from *the terminal*:0:-4745375:
gforth-aarch64-unknown-linux-gnu> in file included from *the terminal*:-1:1:
gforth-aarch64-unknown-linux-gnu> unix/libc.fs:90:1: error: open-lib failed
gforth-aarch64-unknown-linux-gnu> >>>end-c-library<<<
gforth-aarch64-unknown-linux-gnu> Backtrace:
gforth-aarch64-unknown-linux-gnu> libcc.fs:901:29:                         0 $7FFFF7468268 throw
gforth-aarch64-unknown-linux-gnu> libcc.fs:1125:5:                         1 $7FFFF7469A60 compile-wrapper-function1
gforth-aarch64-unknown-linux-gnu> make: [Makefile:1011: lib/gforth/0.7.9_20230518/arm64/libcc-named/libgflibc.la] Error 236 (ignored)
gforth-aarch64-unknown-linux-gnu> touch -c lib/gforth/0.7.9_20230518/arm64/libcc-named/libgflibc.la
gforth-aarch64-unknown-linux-gnu> ./libforth /nix/store/bcd1gggx1pxbjfxzbpmhgh4xr16daz2l-gforth-aarch64-unknown-linux-gnu-0.7.9_20230518/lib/gforth/0.7.9_20230518/arm64/libcc-named unix/socket.fs -e bye
gforth-aarch64-unknown-linux-gnu> /build/source/lib/gforth/0.7.9_20230518/arm64/libcc-named/libgfsocket.so:
gforth-aarch64-unknown-linux-gnu> file not found
gforth-aarch64-unknown-linux-gnu> in file included from *the terminal*:0:-4745375:
gforth-aarch64-unknown-linux-gnu> in file included from *the terminal*:-1:1:
gforth-aarch64-unknown-linux-gnu> unix/socket.fs:51:1: error: open-lib failed
gforth-aarch64-unknown-linux-gnu> >>>end-c-library<<<
gforth-aarch64-unknown-linux-gnu> Backtrace:
gforth-aarch64-unknown-linux-gnu> libcc.fs:901:29:                         0 $7FFFF7468268 throw
gforth-aarch64-unknown-linux-gnu> libcc.fs:1125:5:                         1 $7FFFF7469A60 compile-wrapper-function1
gforth-aarch64-unknown-linux-gnu> make: [Makefile:1011: lib/gforth/0.7.9_20230518/arm64/libcc-named/libgfsocket.la] Error 236 (ignored)
gforth-aarch64-unknown-linux-gnu> touch -c lib/gforth/0.7.9_20230518/arm64/libcc-named/libgfsocket.la
gforth-aarch64-unknown-linux-gnu> ./libforth /nix/store/bcd1gggx1pxbjfxzbpmhgh4xr16daz2l-gforth-aarch64-unknown-linux-gnu-0.7.9_20230518/lib/gforth/0.7.9_20230518/arm64/libcc-named unix/pthread.fs -e bye
gforth-aarch64-unknown-linux-gnu> /build/source/lib/gforth/0.7.9_20230518/arm64/libcc-named/pthread.c: In function 'create_pipe':
gforth-aarch64-unknown-linux-gnu> /build/source/lib/gforth/0.7.9_20230518/arm64/libcc-named/pthread.c:23:3: warning: ignoring return value of 'pipe' declared with attribute 'warn_unused_result' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wunused-result-Wunused-result8;;]
gforth-aarch64-unknown-linux-gnu>    23 |   pipe(epipe);
gforth-aarch64-unknown-linux-gnu>       |   ^~~~~~~~~~~
gforth-aarch64-unknown-linux-gnu> /build/source/lib/gforth/0.7.9_20230518/arm64/libcc-named/libgfpthread.so:
gforth-aarch64-unknown-linux-gnu> file not found
gforth-aarch64-unknown-linux-gnu> in file included from *the terminal*:0:-4745375:
gforth-aarch64-unknown-linux-gnu> in file included from *the terminal*:-1:1:
gforth-aarch64-unknown-linux-gnu> unix/pthread.fs:172:1: error: open-lib failed
gforth-aarch64-unknown-linux-gnu> >>>end-c-library<<<
gforth-aarch64-unknown-linux-gnu> Backtrace:
gforth-aarch64-unknown-linux-gnu> libcc.fs:901:29:                         0 $7FFFF7468268 throw
gforth-aarch64-unknown-linux-gnu> libcc.fs:1125:5:                         1 $7FFFF7469A60 compile-wrapper-function1
gforth-aarch64-unknown-linux-gnu> make: [Makefile:1011: lib/gforth/0.7.9_20230518/arm64/libcc-named/libgfpthread.la] Error 236(ignored)
gforth-aarch64-unknown-linux-gnu> touch -c lib/gforth/0.7.9_20230518/arm64/libcc-named/libgfpthread.la
gforth-aarch64-unknown-linux-gnu> ./libforth /nix/store/bcd1gggx1pxbjfxzbpmhgh4xr16daz2l-gforth-aarch64-unknown-linux-gnu-0.7.9_20230518/lib/gforth/0.7.9_20230518/arm64/libcc-named unix/mmap.fs -e bye
gforth-aarch64-unknown-linux-gnu> /build/source/lib/gforth/0.7.9_20230518/arm64/libcc-named/libgfmmap.so:
gforth-aarch64-unknown-linux-gnu> file not found
gforth-aarch64-unknown-linux-gnu> in file included from *the terminal*:0:-4745375:
gforth-aarch64-unknown-linux-gnu> in file included from *the terminal*:-1:1:
gforth-aarch64-unknown-linux-gnu> unix/mmap.fs:41:1: error: open-lib failed
gforth-aarch64-unknown-linux-gnu> >>>end-c-library<<<
gforth-aarch64-unknown-linux-gnu> Backtrace:
gforth-aarch64-unknown-linux-gnu> libcc.fs:901:29:                         0 $7FFFF7468268 throw
gforth-aarch64-unknown-linux-gnu> libcc.fs:1125:5:                         1 $7FFFF7469A60 compile-wrapper-function1
gforth-aarch64-unknown-linux-gnu> make: [Makefile:1011: lib/gforth/0.7.9_20230518/arm64/libcc-named/libgfmmap.la] Error 236 (ignored)
gforth-aarch64-unknown-linux-gnu> touch -c lib/gforth/0.7.9_20230518/arm64/libcc-named/libgfmmap.la
gforth-aarch64-unknown-linux-gnu> ./libforth /nix/store/bcd1gggx1pxbjfxzbpmhgh4xr16daz2l-gforth-aarch64-unknown-linux-gnu-0.7.9_20230518/lib/gforth/0.7.9_20230518/arm64/libcc-named unix/serial.fs -e bye
gforth-aarch64-unknown-linux-gnu> /build/source/lib/gforth/0.7.9_20230518/arm64/libcc-named/libgfserial.so:
gforth-aarch64-unknown-linux-gnu> file not found
gforth-aarch64-unknown-linux-gnu> in file included from *the terminal*:0:-4745375:
gforth-aarch64-unknown-linux-gnu> in file included from *the terminal*:-1:1:
gforth-aarch64-unknown-linux-gnu> unix/serial.fs:37:1: error: open-lib failed
gforth-aarch64-unknown-linux-gnu> >>>end-c-library<<<
gforth-aarch64-unknown-linux-gnu> Backtrace:
gforth-aarch64-unknown-linux-gnu> libcc.fs:901:29:                         0 $7FFFF7468268 throw
gforth-aarch64-unknown-linux-gnu> libcc.fs:1125:5:                         1 $7FFFF7469A60 compile-wrapper-function1
gforth-aarch64-unknown-linux-gnu> make: [Makefile:1011: lib/gforth/0.7.9_20230518/arm64/libcc-named/libgfserial.la] Error 236 (ignored)
gforth-aarch64-unknown-linux-gnu> touch -c lib/gforth/0.7.9_20230518/arm64/libcc-named/libgfserial.la
gforth-aarch64-unknown-linux-gnu> ./libforth /nix/store/bcd1gggx1pxbjfxzbpmhgh4xr16daz2l-gforth-aarch64-unknown-linux-gnu-0.7.9_20230518/lib/gforth/0.7.9_20230518/arm64/libcc-named unix/filestat.fs -e bye
gforth-aarch64-unknown-linux-gnu> /build/source/lib/gforth/0.7.9_20230518/arm64/libcc-named/libgffilestat.so:
gforth-aarch64-unknown-linux-gnu> file not found
gforth-aarch64-unknown-linux-gnu> in file included from *the terminal*:0:-4745375:
gforth-aarch64-unknown-linux-gnu> in file included from *the terminal*:-1:1:
gforth-aarch64-unknown-linux-gnu> unix/filestat.fs:55:1: error: open-lib failed
gforth-aarch64-unknown-linux-gnu> >>>end-c-library<<<
gforth-aarch64-unknown-linux-gnu> Backtrace:
gforth-aarch64-unknown-linux-gnu> libcc.fs:901:29:                         0 $7FFFF7468268 throw
gforth-aarch64-unknown-linux-gnu> libcc.fs:1125:5:                         1 $7FFFF7469A60 compile-wrapper-function1
gforth-aarch64-unknown-linux-gnu> make: [Makefile:1011: lib/gforth/0.7.9_20230518/arm64/libcc-named/libgffilestat.la] Error 236 (ignored)
gforth-aarch64-unknown-linux-gnu> touch -c lib/gforth/0.7.9_20230518/arm64/libcc-named/libgffilestat.la
gforth-aarch64-unknown-linux-gnu> ./libforth /nix/store/bcd1gggx1pxbjfxzbpmhgh4xr16daz2l-gforth-aarch64-unknown-linux-gnu-0.7.9_20230518/lib/gforth/0.7.9_20230518/arm64/libcc-named unix/time.fs -e bye
gforth-aarch64-unknown-linux-gnu> /build/source/lib/gforth/0.7.9_20230518/arm64/libcc-named/libgftime.so:
gforth-aarch64-unknown-linux-gnu> file not found
gforth-aarch64-unknown-linux-gnu> in file included from *the terminal*:0:-4745375:
gforth-aarch64-unknown-linux-gnu> in file included from *the terminal*:-1:1:
gforth-aarch64-unknown-linux-gnu> unix/time.fs:28:1: error: open-lib failed
gforth-aarch64-unknown-linux-gnu> >>>end-c-library<<<
gforth-aarch64-unknown-linux-gnu> Backtrace:
gforth-aarch64-unknown-linux-gnu> libcc.fs:901:29:                         0 $7FFFF7468268 throw
gforth-aarch64-unknown-linux-gnu> libcc.fs:1125:5:                         1 $7FFFF7469A60 compile-wrapper-function1
gforth-aarch64-unknown-linux-gnu> make: [Makefile:1011: lib/gforth/0.7.9_20230518/arm64/libcc-named/libgftime.la] Error 236 (ignored)
gforth-aarch64-unknown-linux-gnu> touch -c lib/gforth/0.7.9_20230518/arm64/libcc-named/libgftime.la
gforth-aarch64-unknown-linux-gnu> ./libforth /nix/store/bcd1gggx1pxbjfxzbpmhgh4xr16daz2l-gforth-aarch64-unknown-linux-gnu-0.7.9_20230518/lib/gforth/0.7.9_20230518/arm64/libcc-named test/libcc.fs -e bye
gforth-aarch64-unknown-linux-gnu> /build/source/lib/gforth/0.7.9_20230518/arm64/libcc-named/libgflibcc.so:
gforth-aarch64-unknown-linux-gnu> file not found
gforth-aarch64-unknown-linux-gnu> in file included from *the terminal*:0:-4745375:
gforth-aarch64-unknown-linux-gnu> in file included from *the terminal*:-1:1:
gforth-aarch64-unknown-linux-gnu> test/libcc.fs:59:1: error: open-lib failed
gforth-aarch64-unknown-linux-gnu> >>>end-c-library<<<
gforth-aarch64-unknown-linux-gnu> Backtrace:
gforth-aarch64-unknown-linux-gnu> libcc.fs:901:29:                         0 $7FFFF7468268 throw
gforth-aarch64-unknown-linux-gnu> libcc.fs:1125:5:                         1 $7FFFF7469A60 compile-wrapper-function1
gforth-aarch64-unknown-linux-gnu> make: [Makefile:1015: lib/gforth/0.7.9_20230518/arm64/libcc-named/libgflibcc.la] Error 236 (ignored)
gforth-aarch64-unknown-linux-gnu> touch -c lib/gforth/0.7.9_20230518/arm64/libcc-named/libgflibcc.la
gforth-aarch64-unknown-linux-gnu> ./gforthker -p ".:~+:." -e 's" mach32l.fs" include kernel/main.fs' -e bye
gforth-aarch64-unknown-linux-gnu> cross.fs:64:13: warning: redefined g with G
gforth-aarch64-unknown-linux-gnu> locate1.fs:221:7: warning: original location
gforth-aarch64-unknown-linux-gnu> cross.fs:685:32: warning: defined literal .dec as word
gforth-aarch64-unknown-linux-gnu> machpc.fs:26:20: warning: defined literal ec as word
gforth-aarch64-unknown-linux-gnu> cross.fs:1333:12: warning: redefined NIL
gforth-aarch64-unknown-linux-gnu> machpc.fs:22:19: warning: original location
gforth-aarch64-unknown-linux-gnu> kernel/io.fs:70:16: warning: defined literal EBADF as word
gforth-aarch64-unknown-linux-gnu> kernel/nio.fs:124:3: warning: defined literal d. as word
gforth-aarch64-unknown-linux-gnu> kernel/args.fs:90 Warning: interpret2 exists
gforth-aarch64-unknown-linux-gnu> kernel/args.fs:90:3: warning: redefined interpret2
gforth-aarch64-unknown-linux-gnu> kernel/int.fs:666:3: warning: original location
gforth-aarch64-unknown-linux-gnu> Compiling wheres
gforth-aarch64-unknown-linux-gnu> undefined UADDR
gforth-aarch64-unknown-linux-gnu> undefined prelude-mask
gforth-aarch64-unknown-linux-gnu> undefined [compile]
gforth-aarch64-unknown-linux-gnu> undefined prelude-mask
gforth-aarch64-unknown-linux-gnu> undefined [compile]
gforth-aarch64-unknown-linux-gnu> undefined CASE
gforth-aarch64-unknown-linux-gnu> undefined OF
gforth-aarch64-unknown-linux-gnu> undefined ENDOF
gforth-aarch64-unknown-linux-gnu> undefined OF
gforth-aarch64-unknown-linux-gnu> undefined ENDOF
gforth-aarch64-unknown-linux-gnu> undefined OF
gforth-aarch64-unknown-linux-gnu> undefined ENDOF
gforth-aarch64-unknown-linux-gnu> undefined OF
gforth-aarch64-unknown-linux-gnu> undefined ENDOF
gforth-aarch64-unknown-linux-gnu> undefined OF
gforth-aarch64-unknown-linux-gnu> undefined ENDOF
gforth-aarch64-unknown-linux-gnu> undefined OF
gforth-aarch64-unknown-linux-gnu> undefined ENDOF
gforth-aarch64-unknown-linux-gnu> undefined OF
gforth-aarch64-unknown-linux-gnu> undefined ENDOF
gforth-aarch64-unknown-linux-gnu> undefined ENDCASE
gforth-aarch64-unknown-linux-gnu> undefined [compile]
gforth-aarch64-unknown-linux-gnu> undefined UTO
gforth-aarch64-unknown-linux-gnu> undefined UTO
gforth-aarch64-unknown-linux-gnu> undefined UTO
gforth-aarch64-unknown-linux-gnu> set image entry point
gforth-aarch64-unknown-linux-gnu> Unresolved: Nothing!
gforth-aarch64-unknown-linux-gnu> ./move-if-change doc/crossdoc.fd.tmp doc/crossdoc.fd
gforth-aarch64-unknown-linux-gnu> ./gforthker -p ".:~+:." -e "s\" doc/doc.fd.tmp\"" doc/makedoc.fs except.fs startup.fs -e bye
gforth-aarch64-unknown-linux-gnu> ./move-if-change doc/doc.fd.tmp doc/doc.fd
gforth-aarch64-unknown-linux-gnu> env GFORTH_IGNLIB=true /nix/store/yy5ziz8rhzal2jfaznk47dxxgx63075d-gforth-0.7.9_20230518/bin/gforth -p ".:~+:." -e "s\" doc/extradoc.fd.tmp\"" doc/makedoc.fs code.fs objects.fs oof.fs moofglos.fs regexp.fs fft.fs csv.fsi18n.fs  mkdir.fs cilk.fs coverage.fs   unix/libffi.fs -e bye
gforth-aarch64-unknown-linux-gnu> doc/makedoc.fs:67:23: warning: redefined \G
gforth-aarch64-unknown-linux-gnu> kernel/int.fs:217:3: warning: original location
gforth-aarch64-unknown-linux-gnu> objects.fs:416:30: warning: redefined catch
gforth-aarch64-unknown-linux-gnu> kernel/basics.fs:258:7: warning: original location
gforth-aarch64-unknown-linux-gnu> oof.fs:110:11: warning: redefined >o
gforth-aarch64-unknown-linux-gnu> prim:3344:1: warning: original location
gforth-aarch64-unknown-linux-gnu> oof.fs:115:11: warning: redefined o>
gforth-aarch64-unknown-linux-gnu> prim:3349:1: warning: original location
gforth-aarch64-unknown-linux-gnu> oof.fs:418:17: warning: redefined bind
gforth-aarch64-unknown-linux-gnu> objects.fs:475:3: warning: original location
gforth-aarch64-unknown-linux-gnu> oof.fs:501:36: warning: redefined object
gforth-aarch64-unknown-linux-gnu> objects.fs:523:11: warning: original location
gforth-aarch64-unknown-linux-gnu> oof.fs:657:53: warning: redefined interface
gforth-aarch64-unknown-linux-gnu> objects.fs:226:3: warning: original location
gforth-aarch64-unknown-linux-gnu> moofglos.fs:7:47: warning: redefined method
gforth-aarch64-unknown-linux-gnu> objects.fs:157:3: warning: original location
gforth-aarch64-unknown-linux-gnu> moofglos.fs:16:12: warning: redefined class
gforth-aarch64-unknown-linux-gnu> objects.fs:290:3: warning: original location
gforth-aarch64-unknown-linux-gnu> moofglos.fs:21:51: warning: redefined end-class
gforth-aarch64-unknown-linux-gnu> objects.fs:331:3: warning: original location
gforth-aarch64-unknown-linux-gnu> moofglos.fs:36:31: warning: redefined object
gforth-aarch64-unknown-linux-gnu> oof.fs:501:8: warning: original location
gforth-aarch64-unknown-linux-gnu> in file included from *the terminal*:0:-4745375:
gforth-aarch64-unknown-linux-gnu> in file included from *the terminal*:-1:1:
gforth-aarch64-unknown-linux-gnu> in file included from cilk.fs:21:9:
gforth-aarch64-unknown-linux-gnu> unix/pthread.fs:172:1: error: No such file or directory
gforth-aarch64-unknown-linux-gnu> >>>end-c-library<<<
gforth-aarch64-unknown-linux-gnu> Backtrace:
gforth-aarch64-unknown-linux-gnu> mkdir.fs:53:41:                          0 $7FFFF744CCB8 throw
gforth-aarch64-unknown-linux-gnu> libcc.fs:771:26:                         1 $7FFFF7466E90 mkdir-parents
gforth-aarch64-unknown-linux-gnu> libcc.fs:893:2:                          2 $7FFFF7468058 c-library-name-create
gforth-aarch64-unknown-linux-gnu> libcc.fs:1125:5:                         3 $7FFFF7469A60 compile-wrapper-function1
gforth-aarch64-unknown-linux-gnu> make: *** [Makefile:1481: doc/extradoc.fd] Error 254
```
