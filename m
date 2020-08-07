From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity: 2.4.1 -> 2.4.2
Date: Fri, 07 Aug 2020 11:05:50 +0000
Message-ID: <93761.c670463209@nixpkgs.nixlore.dev>
In-Reply-To: <93761@nixpkgs.nixlore.dev>
References: <93761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93761#issuecomment-670463209
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to build the latest unstable nixos, and got:
```
[ 50%] Building C object cmake-proxies/libnyquist/CMakeFiles/libnyquist.dir/__/__/lib-src/libnyquist/nyquist/xlisp/xlobj.c.o
[ 51%] Building C object cmake-proxies/libnyquist/CMakeFiles/libnyquist.dir/__/__/lib-src/libnyquist/nyquist/xlisp/xlpp.c.o
[ 51%] Building C object cmake-proxies/libnyquist/CMakeFiles/libnyquist.dir/__/__/lib-src/libnyquist/nyquist/xlisp/xlprin.c.o
[ 51%] Building C object cmake-proxies/libnyquist/CMakeFiles/libnyquist.dir/__/__/lib-src/libnyquist/nyquist/xlisp/xlread.c.o
[ 51%] Building C object cmake-proxies/libnyquist/CMakeFiles/libnyquist.dir/__/__/lib-src/libnyquist/nyquist/xlisp/xlstr.c.o
/tmp/nix-build-audacity-2.4.2.drv-0/source/lib-src/libnyquist/nyquist/xlisp/xlread.c: In function 'xlload':
/tmp/nix-build-audacity-2.4.2.drv-0/source/lib-src/libnyquist/nyquist/xlisp/xlread.c:176:46: warning: '%s' directive output may be truncated writing up to 250 bytes into a region of size 239 [-Wformat-truncation=]
  176 |         { snprintf(buf, STRMAX, "; loading \"%s\"\n", fullname); stdputstr(buf); }
      |                                              ^~       ~~~~~~~~
In file included from /nix/store/az7cq0n81ywfsmx9adh70d6vaqwklnk7-glibc-2.31-dev/include/stdio.h:867,
                 from /tmp/nix-build-audacity-2.4.2.drv-0/source/lib-src/libnyquist/nyquist/xlisp/xlisp.h:26,
                 from /tmp/nix-build-audacity-2.4.2.drv-0/source/lib-src/libnyquist/nyquist/xlisp/xlread.c:15:
/nix/store/az7cq0n81ywfsmx9adh70d6vaqwklnk7-glibc-2.31-dev/include/bits/stdio2.h:67:10: note: '__builtin___snprintf_chk' output between 14 and 264 bytes into a destination of size 250
   67 |   return __builtin___snprintf_chk (__s, __n, __USE_FORTIFY_LEVEL - 1,
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   68 |        __bos (__s), __fmt, __va_arg_pack ());
      |        ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[ 51%] Building C object cmake-proxies/libnyquist/CMakeFiles/libnyquist.dir/__/__/lib-src/libnyquist/nyquist/xlisp/xlsubr.c.o
[ 51%] Building C object cmake-proxies/libnyquist/CMakeFiles/libnyquist.dir/__/__/lib-src/libnyquist/nyquist/xlisp/xlsym.c.o
[ 51%] Building C object cmake-proxies/libnyquist/CMakeFiles/libnyquist.dir/__/__/lib-src/libnyquist/nyquist/xlisp/xlsys.c.o
[ 51%] Linking CXX static library ../../nix/store/xx63074hvwdywchvnp1f75gjwh0zd4i2-audacity-2.4.2/lib/audacity/liblibnyquist.a
[ 51%] Built target libnyquist
Scanning dependencies of target Audacity
[ 51%] Building CXX object src/CMakeFiles/Audacity.dir/cmake_pch_x86_64.hxx.gch
[ 51%] Building CXX object src/CMakeFiles/Audacity.dir/AColor.cpp.o
[ 51%] Building CXX object src/CMakeFiles/Audacity.dir/AboutDialog.cpp.o
g++: error: unrecognized command line option '-Xarch_x86_64'; did you mean '-march=x86-64'?
make[2]: *** [src/CMakeFiles/Audacity.dir/build.make:98: src/CMakeFiles/Audacity.dir/AColor.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
g++: error: unrecognized command line option '-Xarch_x86_64'; did you mean '-march=x86-64'?
make[2]: *** [src/CMakeFiles/Audacity.dir/build.make:113: src/CMakeFiles/Audacity.dir/AboutDialog.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:900: src/CMakeFiles/Audacity.dir/all] Error 2
make: *** [Makefile:149: all] Error 2
builder for '/nix/store/79vkjm310s3w2hs6fplfcb68aabkfyz6-audacity-2.4.2.drv' failed with exit code 2
error: build of '/nix/store/79vkjm310s3w2hs6fplfcb68aabkfyz6-audacity-2.4.2.drv' on 'ssh://nxb-4' failed: builder for '/nix/store/79vkjm310s3w2hs6fplfcb68aabkfyz6-audacity-2.4.2.drv' failed with exit code 2
builder for '/nix/store/79vkjm310s3w2hs6fplfcb68aabkfyz6-audacity-2.4.2.drv' failed with exit code 1
```

Any ideas?
