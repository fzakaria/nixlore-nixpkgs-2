From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emscripten: 2.0.27 -> 3.0.0
Date: Mon, 28 Mar 2022 16:51:04 +0000
Message-ID: <149083.c1080899299@nixpkgs.nixlore.dev>
In-Reply-To: <149083@nixpkgs.nixlore.dev>
References: <149083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149083#issuecomment-1080899299
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far for testing purposes, I've tried commenting out the two lines at https://github.com/NixOS/nixpkgs/blob/f1108e0477b5bd07c3c139e559b7dedd1559eb61/pkgs/development/compilers/emscripten/default.nix#L51-L53 to reset emscripten to go back to at first using the home directory for caching, and then adding the following to https://github.com/NixOS/nixpkgs/blob/634141959076a8ab69ca2cca0f266852256d79ee/pkgs/development/em-modules/generic/default.nix#L21-L29:
```
mkdir -p .emscriptencache
export EM_CACHE = $(pwd)/.emscriptencache
```

From here, the build proceeds much further, though doesn't quite complete:

```
$ nix-env -f $NIXPKGS -iA emscriptenPackages.zlib
...
/nix/store/9b5n7bz8mdnamzg2x4fiq35y4pgqvmdp-emscripten-3.0.0/bin/emcc -O3 -fPIC -D_LARGEFILE64_SOURCE=1 -DHAVE_HIDDEN  -DPIC -c -o objs/inflate.o inflate.c
/nix/store/9b5n7bz8mdnamzg2x4fiq35y4pgqvmdp-emscripten-3.0.0/bin/emcc -O3 -fPIC -D_LARGEFILE64_SOURCE=1 -DHAVE_HIDDEN  -DPIC -c -o objs/inftrees.o inftrees.c
/nix/store/9b5n7bz8mdnamzg2x4fiq35y4pgqvmdp-emscripten-3.0.0/bin/emcc -O3 -fPIC -D_LARGEFILE64_SOURCE=1 -DHAVE_HIDDEN  -DPIC -c -o objs/trees.o trees.c
/nix/store/9b5n7bz8mdnamzg2x4fiq35y4pgqvmdp-emscripten-3.0.0/bin/emcc -O3 -fPIC -D_LARGEFILE64_SOURCE=1 -DHAVE_HIDDEN  -DPIC -c -o objs/zutil.o zutil.c
/nix/store/9b5n7bz8mdnamzg2x4fiq35y4pgqvmdp-emscripten-3.0.0/bin/emcc -O3 -fPIC -D_LARGEFILE64_SOURCE=1 -DHAVE_HIDDEN  -DPIC -c -o objs/compress.o compress.c
/nix/store/9b5n7bz8mdnamzg2x4fiq35y4pgqvmdp-emscripten-3.0.0/bin/emcc -O3 -fPIC -D_LARGEFILE64_SOURCE=1 -DHAVE_HIDDEN  -DPIC -c -o objs/uncompr.o uncompr.c
/nix/store/9b5n7bz8mdnamzg2x4fiq35y4pgqvmdp-emscripten-3.0.0/bin/emcc -O3 -fPIC -D_LARGEFILE64_SOURCE=1 -DHAVE_HIDDEN  -DPIC -c -o objs/gzclose.o gzclose.c
/nix/store/9b5n7bz8mdnamzg2x4fiq35y4pgqvmdp-emscripten-3.0.0/bin/emcc -O3 -fPIC -D_LARGEFILE64_SOURCE=1 -DHAVE_HIDDEN  -DPIC -c -o objs/gzlib.o gzlib.c
/nix/store/9b5n7bz8mdnamzg2x4fiq35y4pgqvmdp-emscripten-3.0.0/bin/emcc -O3 -fPIC -D_LARGEFILE64_SOURCE=1 -DHAVE_HIDDEN  -DPIC -c -o objs/gzread.o gzread.c
/nix/store/9b5n7bz8mdnamzg2x4fiq35y4pgqvmdp-emscripten-3.0.0/bin/emcc -O3 -fPIC -D_LARGEFILE64_SOURCE=1 -DHAVE_HIDDEN  -DPIC -c -o objs/gzwrite.o gzwrite.c
/nix/store/9b5n7bz8mdnamzg2x4fiq35y4pgqvmdp-emscripten-3.0.0/bin/emcc -O3 -fPIC -D_LARGEFILE64_SOURCE=1 -DHAVE_HIDDEN -o libz.1.2.11.dylib adler32.lo crc32.lo deflate.lo infback.lo inffast.lo inflate.lo inftrees.lo trees.lo zutil.lo compress.lo uncompr.lo gzclose.lo gzlib.lo gzread.lo gzwrite.lo  -lc 
emcc: warning: generating an executable with an object extension (.dylib).  If you meant to build an object file please use `-c, `-r`, or `-shared` [-Wemcc]
rm -f libz.dylib libz.1.dylib
ln -s libz.1.2.11.dylib libz.dylib
ln -s libz.1.2.11.dylib libz.1.dylib
/nix/store/9b5n7bz8mdnamzg2x4fiq35y4pgqvmdp-emscripten-3.0.0/bin/emcc -O3 -D_LARGEFILE64_SOURCE=1 -DHAVE_HIDDEN -o examplesh example.o -L. libz.1.2.11.dylib
emcc: warning: unrecognized file type: `libz.1.2.11.dylib`.  Mapping to `-lz.1.2.11` and hoping for the best [-Wmap-unrecognized-libraries]
wasm-ld: error: unknown file type: ./libz.1.2.11.dylib
emcc: error: '/nix/store/vwy1ijhzxzp8a7qg45b6sivqrjsa19ap-emscripten-llvm-3.0.0/bin/wasm-ld -o examplesh.wasm example.o -L. ./libz.1.2.11.dylib -L/private/tmp/nix-build-emscripten-zlib-1.2.11.drv-0/.emscripten_cache/sysroot/lib/wasm32-emscripten -lGL -lal -lhtml5 -lstubs -lc -lcompiler_rt -lc++-noexcept -lc++abi-noexcept -ldlmalloc -lc_rt -lsockets -mllvm -combiner-global-alias-analysis=false -mllvm -enable-emscripten-sjlj -mllvm -disable-lsr --import-undefined --strip-debug --export-if-defined=main --export-if-defined=stackSave --export-if-defined=stackRestore --export-if-defined=stackAlloc --export-if-defined=__wasm_call_ctors --export-if-defined=__errno_location --export-if-defined=__start_em_asm --export-if-defined=__stop_em_asm --export-table -z stack-size=5242880 --initial-memory=16777216 --no-entry --max-memory=16777216 --global-base=1024' failed (returned 1)
make: *** [Makefile:295: examplesh] Error 1
emmake: error: 'make' failed (returned 2)
error: builder for '/nix/store/pk4dhvmf5lx2b5fj2y4f235gd3p8gxrb-emscripten-zlib-1.2.11.drv' failed with exit code 1;
       last 10 log lines:
       > emcc: warning: generating an executable with an object extension (.dylib).  If you meant to build an object file please use `-c, `-r`, or `-shared` [-Wemcc]
       > rm -f libz.dylib libz.1.dylib
       > ln -s libz.1.2.11.dylib libz.dylib
       > ln -s libz.1.2.11.dylib libz.1.dylib
       > /nix/store/9b5n7bz8mdnamzg2x4fiq35y4pgqvmdp-emscripten-3.0.0/bin/emcc -O3 -D_LARGEFILE64_SOURCE=1 -DHAVE_HIDDEN -o examplesh example.o -L. libz.1.2.11.dylib
       > emcc: warning: unrecognized file type: `libz.1.2.11.dylib`.  Mapping to `-lz.1.2.11` and hoping for the best [-Wmap-unrecognized-libraries]
       > wasm-ld: error: unknown file type: ./libz.1.2.11.dylib
       > emcc: error: '/nix/store/vwy1ijhzxzp8a7qg45b6sivqrjsa19ap-emscripten-llvm-3.0.0/bin/wasm-ld -o examplesh.wasm example.o -L. ./libz.1.2.11.dylib -L/private/tmp/nix-build-emscripten-zlib-1.2.11.drv-0/.emscripten_cache/sysroot/lib/wasm32-emscripten -lGL -lal -lhtml5 -lstubs -lc -lcompiler_rt -lc++-noexcept -lc++abi-noexcept -ldlmalloc -lc_rt -lsockets -mllvm -combiner-global-alias-analysis=false -mllvm -enable-emscripten-sjlj -mllvm -disable-lsr --import-undefined --strip-debug --export-if-defined=main --export-if-defined=stackSave --export-if-defined=stackRestore --export-if-defined=stackAlloc --export-if-defined=__wasm_call_ctors --export-if-defined=__errno_location --export-if-defined=__start_em_asm --export-if-defined=__stop_em_asm --export-table -z stack-size=5242880 --initial-memory=16777216 --no-entry --max-memory=16777216 --global-base=1024' failed (returned 1)
       > make: *** [Makefile:295: examplesh] Error 1
       > emmake: error: 'make' failed (returned 2)
       For full logs, run 'nix log /nix/store/pk4dhvmf5lx2b5fj2y4f235gd3p8gxrb-emscripten-zlib-1.2.11.drv'.
```
