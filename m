From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emscripten: 2.0.27 -> 3.0.0
Date: Mon, 28 Mar 2022 14:45:19 +0000
Message-ID: <149083.c1080746851@nixpkgs.nixlore.dev>
In-Reply-To: <149083@nixpkgs.nixlore.dev>
References: <149083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149083#issuecomment-1080746851
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @SuperSandro2000, though while `emscripten` alone is now working for me, I'm also noticing that this is triggering what @siraben noted above. Perhaps related to #139943 (@gebner -- perhaps not EXACTLY the same)
```
$ nix-env -f $NIXPKGS -iA emscriptenPackages.zlib  
installing 'emscripten-zlib-1.2.11'
this derivation will be built:
  /nix/store/cqrfxgw3wvs8sj5khr1cxk1hr4r126pc-emscripten-zlib-1.2.11.drv
building '/nix/store/cqrfxgw3wvs8sj5khr1cxk1hr4r126pc-emscripten-zlib-1.2.11.drv'...
unpacking sources
unpacking source archive /nix/store/rrzja19jbqxbfryp2zchb2ma5h041rxh-zlib-1.2.11.tar.gz
source root is zlib-1.2.11
setting SOURCE_DATE_EPOCH to timestamp 1484501380 of file zlib-1.2.11/zutil.c
patching sources
configuring
configure: ./configure --prefix=/nix/store/jajb19pry7y7k3yl09xp52pglx5qag34-emscripten-zlib-1.2.11 --shared
Checking for shared library support...
No shared library support; try without defining CC and CFLAGS
Building static library libz.a version 1.2.11 with /nix/store/6nfzi581f2bghw21n5jaba7xvh0zz6zx-emscripten-3.0.0/bin/emcc.
Checking for size_t... Yes.
Checking for off64_t... Yes.
Checking for fseeko... Yes.
Checking for strerror... No.
Checking for unistd.h... Yes.
Checking for stdarg.h... Yes.
Checking whether to use vs[n]printf() or s[n]printf()... using vs[n]printf().
Checking for vsnprintf() in stdio.h... No.
  WARNING: vsnprintf() not found, falling back to vsprintf(). zlib
  can build but will be open to possible buffer-overflow security
  vulnerabilities.
Checking for return value of vsprintf()... Yes.
Checking for attribute(visibility) support... Yes.
building
make: make
/nix/store/6nfzi581f2bghw21n5jaba7xvh0zz6zx-emscripten-3.0.0/bin/emcc -O3 -D_LARGEFILE64_SOURCE=1 -DNO_STRERROR -DNO_vsnprintf -DHAVE_HIDDEN -I. -c -o example.o test/example.c
/nix/store/6nfzi581f2bghw21n5jaba7xvh0zz6zx-emscripten-3.0.0/bin/emcc -O3 -D_LARGEFILE64_SOURCE=1 -DNO_STRERROR -DNO_vsnprintf -DHAVE_HIDDEN  -c -o adler32.o adler32.c
/nix/store/6nfzi581f2bghw21n5jaba7xvh0zz6zx-emscripten-3.0.0/bin/emcc -O3 -D_LARGEFILE64_SOURCE=1 -DNO_STRERROR -DNO_vsnprintf -DHAVE_HIDDEN  -c -o crc32.o crc32.c
/nix/store/6nfzi581f2bghw21n5jaba7xvh0zz6zx-emscripten-3.0.0/bin/emcc -O3 -D_LARGEFILE64_SOURCE=1 -DNO_STRERROR -DNO_vsnprintf -DHAVE_HIDDEN  -c -o deflate.o deflate.c
/nix/store/6nfzi581f2bghw21n5jaba7xvh0zz6zx-emscripten-3.0.0/bin/emcc -O3 -D_LARGEFILE64_SOURCE=1 -DNO_STRERROR -DNO_vsnprintf -DHAVE_HIDDEN  -c -o infback.o infback.c
/nix/store/6nfzi581f2bghw21n5jaba7xvh0zz6zx-emscripten-3.0.0/bin/emcc -O3 -D_LARGEFILE64_SOURCE=1 -DNO_STRERROR -DNO_vsnprintf -DHAVE_HIDDEN  -c -o inffast.o inffast.c
/nix/store/6nfzi581f2bghw21n5jaba7xvh0zz6zx-emscripten-3.0.0/bin/emcc -O3 -D_LARGEFILE64_SOURCE=1 -DNO_STRERROR -DNO_vsnprintf -DHAVE_HIDDEN  -c -o inflate.o inflate.c
/nix/store/6nfzi581f2bghw21n5jaba7xvh0zz6zx-emscripten-3.0.0/bin/emcc -O3 -D_LARGEFILE64_SOURCE=1 -DNO_STRERROR -DNO_vsnprintf -DHAVE_HIDDEN  -c -o inftrees.o inftrees.c
/nix/store/6nfzi581f2bghw21n5jaba7xvh0zz6zx-emscripten-3.0.0/bin/emcc -O3 -D_LARGEFILE64_SOURCE=1 -DNO_STRERROR -DNO_vsnprintf -DHAVE_HIDDEN  -c -o trees.o trees.c
/nix/store/6nfzi581f2bghw21n5jaba7xvh0zz6zx-emscripten-3.0.0/bin/emcc -O3 -D_LARGEFILE64_SOURCE=1 -DNO_STRERROR -DNO_vsnprintf -DHAVE_HIDDEN  -c -o zutil.o zutil.c
/nix/store/6nfzi581f2bghw21n5jaba7xvh0zz6zx-emscripten-3.0.0/bin/emcc -O3 -D_LARGEFILE64_SOURCE=1 -DNO_STRERROR -DNO_vsnprintf -DHAVE_HIDDEN  -c -o compress.o compress.c
/nix/store/6nfzi581f2bghw21n5jaba7xvh0zz6zx-emscripten-3.0.0/bin/emcc -O3 -D_LARGEFILE64_SOURCE=1 -DNO_STRERROR -DNO_vsnprintf -DHAVE_HIDDEN  -c -o uncompr.o uncompr.c
/nix/store/6nfzi581f2bghw21n5jaba7xvh0zz6zx-emscripten-3.0.0/bin/emcc -O3 -D_LARGEFILE64_SOURCE=1 -DNO_STRERROR -DNO_vsnprintf -DHAVE_HIDDEN  -c -o gzclose.o gzclose.c
/nix/store/6nfzi581f2bghw21n5jaba7xvh0zz6zx-emscripten-3.0.0/bin/emcc -O3 -D_LARGEFILE64_SOURCE=1 -DNO_STRERROR -DNO_vsnprintf -DHAVE_HIDDEN  -c -o gzlib.o gzlib.c
/nix/store/6nfzi581f2bghw21n5jaba7xvh0zz6zx-emscripten-3.0.0/bin/emcc -O3 -D_LARGEFILE64_SOURCE=1 -DNO_STRERROR -DNO_vsnprintf -DHAVE_HIDDEN  -c -o gzread.o gzread.c
/nix/store/6nfzi581f2bghw21n5jaba7xvh0zz6zx-emscripten-3.0.0/bin/emcc -O3 -D_LARGEFILE64_SOURCE=1 -DNO_STRERROR -DNO_vsnprintf -DHAVE_HIDDEN  -c -o gzwrite.o gzwrite.c
ar -r libz.a adler32.o crc32.o deflate.o infback.o inffast.o inflate.o inftrees.o trees.o zutil.o compress.o uncompr.o gzclose.o gzlib.o gzread.o gzwrite.o 
ar: creating archive libz.a
/nix/store/6nfzi581f2bghw21n5jaba7xvh0zz6zx-emscripten-3.0.0/bin/emcc -O3 -D_LARGEFILE64_SOURCE=1 -DNO_STRERROR -DNO_vsnprintf -DHAVE_HIDDEN -o example example.o -L. libz.a
cache:INFO: generating system library: sysroot/lib/wasm32-emscripten/libstubs.a... (this will be cached in "/nix/store/6nfzi581f2bghw21n5jaba7xvh0zz6zx-emscripten-3.0.0/share/emscripten/cache/sysroot/lib/wasm32-emscripten/libstubs.a" for subsequent builds)
Traceback (most recent call last):
  File "/nix/store/6nfzi581f2bghw21n5jaba7xvh0zz6zx-emscripten-3.0.0/share/emscripten/emcc.py", line 3863, in <module>
    sys.exit(main(sys.argv))
  File "/nix/store/6nfzi581f2bghw21n5jaba7xvh0zz6zx-emscripten-3.0.0/share/emscripten/emcc.py", line 3856, in main
    ret = run(args)
  File "/nix/store/6nfzi581f2bghw21n5jaba7xvh0zz6zx-emscripten-3.0.0/share/emscripten/emcc.py", line 1114, in run
    phase_calculate_system_libraries(state, linker_arguments, linker_inputs, newargs)
  File "/nix/store/3j4k5ja8zpr7v5xiyfgjwjb8qnl4iycv-python3-3.9.10/lib/python3.9/contextlib.py", line 79, in inner
    return func(*args, **kwds)
  File "/nix/store/6nfzi581f2bghw21n5jaba7xvh0zz6zx-emscripten-3.0.0/share/emscripten/emcc.py", line 2570, in phase_calculate_system_libraries
    extra_files_to_link += system_libs.calculate([f for _, f in sorted(linker_inputs)] + extra_files_to_link, forced=state.forced_stdlibs)
  File "/nix/store/6nfzi581f2bghw21n5jaba7xvh0zz6zx-emscripten-3.0.0/share/emscripten/tools/system_libs.py", line 1721, in calculate
    add_library('libstubs')
  File "/nix/store/6nfzi581f2bghw21n5jaba7xvh0zz6zx-emscripten-3.0.0/share/emscripten/tools/system_libs.py", line 1681, in add_library
    libs_to_link.append((lib.get_link_flag(), need_whole_archive))
  File "/nix/store/6nfzi581f2bghw21n5jaba7xvh0zz6zx-emscripten-3.0.0/share/emscripten/tools/system_libs.py", line 320, in get_link_flag
    fullpath = self.get_path()
  File "/nix/store/6nfzi581f2bghw21n5jaba7xvh0zz6zx-emscripten-3.0.0/share/emscripten/tools/system_libs.py", line 312, in get_path
    return shared.Cache.get_lib(self.get_filename(), self.build)
  File "/nix/store/6nfzi581f2bghw21n5jaba7xvh0zz6zx-emscripten-3.0.0/share/emscripten/tools/cache.py", line 139, in get_lib
    return self.get(name, *args, **kwargs)
  File "/nix/store/6nfzi581f2bghw21n5jaba7xvh0zz6zx-emscripten-3.0.0/share/emscripten/tools/cache.py", line 167, in get
    creator(cachename)
  File "/nix/store/6nfzi581f2bghw21n5jaba7xvh0zz6zx-emscripten-3.0.0/share/emscripten/tools/system_libs.py", line 391, in build
    utils.safe_ensure_dirs(build_dir)
  File "/nix/store/6nfzi581f2bghw21n5jaba7xvh0zz6zx-emscripten-3.0.0/share/emscripten/tools/utils.py", line 28, in safe_ensure_dirs
    os.makedirs(dirname, exist_ok=True)
  File "/nix/store/3j4k5ja8zpr7v5xiyfgjwjb8qnl4iycv-python3-3.9.10/lib/python3.9/os.py", line 225, in makedirs
    mkdir(name, mode)
PermissionError: [Errno 13] Permission denied: '/nix/store/6nfzi581f2bghw21n5jaba7xvh0zz6zx-emscripten-3.0.0/share/emscripten/cache/build/libstubs'
make: *** [Makefile:289: example] Error 1
emmake: error: 'make' failed (returned 2)
error: builder for '/nix/store/cqrfxgw3wvs8sj5khr1cxk1hr4r126pc-emscripten-zlib-1.2.11.drv' failed with exit code 1;
       last 10 log lines:
       >     creator(cachename)
       >   File "/nix/store/6nfzi581f2bghw21n5jaba7xvh0zz6zx-emscripten-3.0.0/share/emscripten/tools/system_libs.py", line 391, in build
       >     utils.safe_ensure_dirs(build_dir)
       >   File "/nix/store/6nfzi581f2bghw21n5jaba7xvh0zz6zx-emscripten-3.0.0/share/emscripten/tools/utils.py", line 28, in safe_ensure_dirs
       >     os.makedirs(dirname, exist_ok=True)
       >   File "/nix/store/3j4k5ja8zpr7v5xiyfgjwjb8qnl4iycv-python3-3.9.10/lib/python3.9/os.py", line 225, in makedirs
       >     mkdir(name, mode)
       > PermissionError: [Errno 13] Permission denied: '/nix/store/6nfzi581f2bghw21n5jaba7xvh0zz6zx-emscripten-3.0.0/share/emscripten/cache/build/libstubs'
       > make: *** [Makefile:289: example] Error 1
       > emmake: error: 'make' failed (returned 2)
       For full logs, run 'nix log /nix/store/cqrfxgw3wvs8sj5khr1cxk1hr4r126pc-emscripten-zlib-1.2.11.drv'.
```
