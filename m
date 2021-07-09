From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: Add pzstd to compiled binaries
Date: Fri, 09 Jul 2021 18:40:24 +0000
Message-ID: <128824.c877382993@nixpkgs.nixlore.dev>
In-Reply-To: <128824@nixpkgs.nixlore.dev>
References: <128824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128824#issuecomment-877382993
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks cross-compilation:

```
[ 46%] Linking CXX executable gen_html
[ 46%] Built target gen_html
Scanning dependencies of target zstd_manual.html
[ 48%] Update zstd manual
/nix/store/zj81gr7rmfva41iv9hv8dlfr5ks3c246-bash-4.4-p23/bin/bash: ./gen_html: cannot execute binary file: Exec format error
make[2]: *** [contrib/gen_html/CMakeFiles/zstd_manual.html.dir/build.make:77: contrib/gen_html/CMakeFiles/zstd_manual.html] Error 126
make[1]: *** [CMakeFiles/Makefile2:594: contrib/gen_html/CMakeFiles/zstd_manual.html.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 50%] Building C object lib/CMakeFiles/libzstd_shared.dir/build/source/lib/decompress/zstd_ddict.c.o
[ 51%] Building C object lib/CMakeFiles/libzstd_shared.dir/build/source/lib/decompress/zstd_decompress.c.o
[ 53%] Building C object lib/CMakeFiles/libzstd_shared.dir/build/source/lib/decompress/zstd_decompress_block.c.o
[ 54%] Building C object lib/CMakeFiles/libzstd_shared.dir/build/source/lib/dictBuilder/cover.c.o
[ 56%] Building C object lib/CMakeFiles/libzstd_shared.dir/build/source/lib/dictBuilder/divsufsort.c.o
[ 58%] Building C object lib/CMakeFiles/libzstd_shared.dir/build/source/lib/dictBuilder/fastcover.c.o
[ 59%] Building C object lib/CMakeFiles/libzstd_shared.dir/build/source/lib/dictBuilder/zdict.c.o
[ 61%] Linking C shared library libzstd.so
[ 61%] Built target libzstd_shared
make: *** [Makefile:149: all] Error 2
```

I'll take a look on how to fix this, but I'm low on time today.

Edit: the easiest way would be to just not build contrib when cross-compiling. It's not ideal, but it seems that you can't easily build for build vs host system with cmake, so the 'custom command' used for building the manual will always be an issue.
