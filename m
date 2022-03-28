From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emscripten: 2.0.27 -> 3.0.0
Date: Mon, 28 Mar 2022 17:42:07 +0000
Message-ID: <149083.c1080955231@nixpkgs.nixlore.dev>
In-Reply-To: <149083@nixpkgs.nixlore.dev>
References: <149083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149083#issuecomment-1080955231
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a followup, those changes seem to work okay on linux:
```
...
/nix/store/4imy9v4ldbfv21xyzxv68ydar7m844vk-emscripten-3.0.0/bin/emcc -O3 -fPIC -D_LARGEFILE64_SOURCE=1 -DHAVE_HIDDEN  -DPIC -c -o objs/gzread.o gzread.c
/nix/store/4imy9v4ldbfv21xyzxv68ydar7m844vk-emscripten-3.0.0/bin/emcc -O3 -fPIC -D_LARGEFILE64_SOURCE=1 -DHAVE_HIDDEN  -DPIC -c -o objs/gzwrite.o gzwrite.c
/nix/store/4imy9v4ldbfv21xyzxv68ydar7m844vk-emscripten-3.0.0/bin/emcc -O3 -fPIC -D_LARGEFILE64_SOURCE=1 -DHAVE_HIDDEN -o libz.so.1.2.11 adler32.lo crc32.lo deflate.lo infback.lo inffast.lo inflate.lo inftrees.lo trees.lo zutil.lo compress.lo uncompr.lo gzclose.lo gzlib.lo gzread.lo gzwrite.lo  -lc 
emcc: warning: generating an executable with an object extension (.so).  If you meant to build an object file please use `-c, `-r`, or `-shared` [-Wemcc]
rm -f libz.so libz.so.1
ln -s libz.so.1.2.11 libz.so
ln -s libz.so.1.2.11 libz.so.1
/nix/store/4imy9v4ldbfv21xyzxv68ydar7m844vk-emscripten-3.0.0/bin/emcc -O3 -D_LARGEFILE64_SOURCE=1 -DHAVE_HIDDEN -o examplesh example.o -L. libz.so.1.2.11
emcc: warning: unrecognized file type: `libz.so.1.2.11`.  Mapping to `-lz` and hoping for the best [-Wmap-unrecognized-libraries]
/nix/store/4imy9v4ldbfv21xyzxv68ydar7m844vk-emscripten-3.0.0/bin/emcc -O3 -D_LARGEFILE64_SOURCE=1 -DHAVE_HIDDEN -o minigzipsh minigzip.o -L. libz.so.1.2.11
emcc: warning: unrecognized file type: `libz.so.1.2.11`.  Mapping to `-lz` and hoping for the best [-Wmap-unrecognized-libraries]
/nix/store/4imy9v4ldbfv21xyzxv68ydar7m844vk-emscripten-3.0.0/bin/emcc -O3 -D_LARGEFILE64_SOURCE=1 -DHAVE_HIDDEN -I. -D_FILE_OFFSET_BITS=64 -c -o example64.o test/example.c
/nix/store/4imy9v4ldbfv21xyzxv68ydar7m844vk-emscripten-3.0.0/bin/emcc -O3 -D_LARGEFILE64_SOURCE=1 -DHAVE_HIDDEN -o example64 example64.o -L. libz.a
/nix/store/4imy9v4ldbfv21xyzxv68ydar7m844vk-emscripten-3.0.0/bin/emcc -O3 -D_LARGEFILE64_SOURCE=1 -DHAVE_HIDDEN -I. -D_FILE_OFFSET_BITS=64 -c -o minigzip64.o test/minigzip.c
/nix/store/4imy9v4ldbfv21xyzxv68ydar7m844vk-emscripten-3.0.0/bin/emcc -O3 -D_LARGEFILE64_SOURCE=1 -DHAVE_HIDDEN -o minigzip64 minigzip64.o -L. libz.a
running tests
================= testing zlib using node =================
Compiling a custom test
++ emcc -O2 -s EMULATE_FUNCTION_POINTER_CASTS=1 test/example.c -DZ_SOLO -L. libz.so.1.2.11 -I . -o example.js
emcc: warning: unrecognized file type: `libz.so.1.2.11`.  Mapping to `-lz` and hoping for the best [-Wmap-unrecognized-libraries]
++ echo 'Using node to execute the test'
Using node to execute the test
++ /nix/store/46g0dmf6rcpikbzs22y7w4amyg0ciksi-nodejs-16.14.2/bin/node ./example.js
zlib version 1.2.11 = 0x12b0, compile flags = 0x95
inflate(): hello, hello!
large_inflate(): OK
after inflateSync(): hello, hello!
inflate with dictionary: hello, hello!
++ set +x
it seems to work! very good.
================= /testing zlib using node =================
installing
make: make install
rm -f /nix/store/d2svlvzxgps9lzvpahv9k4x8mwjvfcny-emscripten-zlib-1.2.11/lib/libz.a
cp libz.a /nix/store/d2svlvzxgps9lzvpahv9k4x8mwjvfcny-emscripten-zlib-1.2.11/lib
chmod 644 /nix/store/d2svlvzxgps9lzvpahv9k4x8mwjvfcny-emscripten-zlib-1.2.11/lib/libz.a
cp libz.so.1.2.11 /nix/store/d2svlvzxgps9lzvpahv9k4x8mwjvfcny-emscripten-zlib-1.2.11/lib
chmod 755 /nix/store/d2svlvzxgps9lzvpahv9k4x8mwjvfcny-emscripten-zlib-1.2.11/lib/libz.so.1.2.11
rm -f /nix/store/d2svlvzxgps9lzvpahv9k4x8mwjvfcny-emscripten-zlib-1.2.11/share/man/man3/zlib.3
cp zlib.3 /nix/store/d2svlvzxgps9lzvpahv9k4x8mwjvfcny-emscripten-zlib-1.2.11/share/man/man3
chmod 644 /nix/store/d2svlvzxgps9lzvpahv9k4x8mwjvfcny-emscripten-zlib-1.2.11/share/man/man3/zlib.3
rm -f /nix/store/d2svlvzxgps9lzvpahv9k4x8mwjvfcny-emscripten-zlib-1.2.11/lib/pkgconfig/zlib.pc
cp zlib.pc /nix/store/d2svlvzxgps9lzvpahv9k4x8mwjvfcny-emscripten-zlib-1.2.11/lib/pkgconfig
chmod 644 /nix/store/d2svlvzxgps9lzvpahv9k4x8mwjvfcny-emscripten-zlib-1.2.11/lib/pkgconfig/zlib.pc
rm -f /nix/store/d2svlvzxgps9lzvpahv9k4x8mwjvfcny-emscripten-zlib-1.2.11/include/zlib.h /nix/store/d2svlvzxgps9lzvpahv9k4x8mwjvfcny-emscripten-zlib-1.2.11/include/zconf.h
cp zlib.h zconf.h /nix/store/d2svlvzxgps9lzvpahv9k4x8mwjvfcny-emscripten-zlib-1.2.11/include
chmod 644 /nix/store/d2svlvzxgps9lzvpahv9k4x8mwjvfcny-emscripten-zlib-1.2.11/include/zlib.h /nix/store/d2svlvzxgps9lzvpahv9k4x8mwjvfcny-emscripten-zlib-1.2.11/include/zconf.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d2svlvzxgps9lzvpahv9k4x8mwjvfcny-emscripten-zlib-1.2.11
gzipping man pages under /nix/store/d2svlvzxgps9lzvpahv9k4x8mwjvfcny-emscripten-zlib-1.2.11/share/man/
patching script interpreter paths in /nix/store/d2svlvzxgps9lzvpahv9k4x8mwjvfcny-emscripten-zlib-1.2.11
checking for references to /build/ in /nix/store/d2svlvzxgps9lzvpahv9k4x8mwjvfcny-emscripten-zlib-1.2.11...
building '/nix/store/4rkz6icd7xjk63f9556j8i0xzhywr7n4-user-environment.drv'...
```
