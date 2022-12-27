From: "bcardiff" <bcardiff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] crystal: 1.2 -> 1.7
Date: Tue, 27 Dec 2022 02:12:06 +0000
Message-ID: <195606.c1365555066@nixpkgs.nixlore.dev>
In-Reply-To: <195606@nixpkgs.nixlore.dev>
References: <195606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195606#issuecomment-1365555066
X-GitHub-Login: bcardiff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macOS 12.6.1 (Monterrey)

```
nixpkgs % uname -a
Darwin galera.local 21.6.0 Darwin Kernel Version 21.6.0: Thu Sep 29 20:12:57 PDT 2022; root:xnu-8020.240.7~1/RELEASE_X86_64 x86_64 i386 MacBookPro16,1 Darwin
```

Building `a979bd9214a622ef444a20e2023d37c268c43ea4` I got

```
% nix-build -A crystal .
these derivations will be built:
  /nix/store/pwlhra7iy35xljqgrb9sqa7i2i4z91m4-crystal-1.6.2.drv
building '/nix/store/pwlhra7iy35xljqgrb9sqa7i2i4z91m4-crystal-1.6.2.drv'...
unpacking sources
unpacking source archive /nix/store/n5zijddfgjn4vrl0nwl7b7h9190wr5ff-source
source root is source
patching sources
applying patch /nix/store/jf31m11h0h5xpmgzpa2a4j0dm7kjsqyh-tzdata.patch
patching file src/crystal/system/unix/time.cr
configuring
no configure script, doing nothing
building
build flags: -j16 SHELL=/nix/store/2198gb5ws3cyma9cxrx3clq6p83781kc-bash-5.1-p16/bin/bash CRYSTAL_CONFIG_VERSION=1.6.2 progress=1 all docs release=1
Using /nix/store/5axyk93lvvxwzjpsgwrihzmzw4lxm6cm-llvm-13.0.1-dev/bin/llvm-config [version= 13.0.1]
clang++ -c  -o src/llvm/ext/llvm_ext.o src/llvm/ext/llvm_ext.cc -I/nix/store/5axyk93lvvxwzjpsgwrihzmzw4lxm6cm-llvm-13.0.1-dev/include -std=c++14 -stdlib=libc++  -fno-exceptions -D__STDC_CONSTANT_MACROS -D__STDC_FORMAT_MACROS -D__STDC_LIMIT_MACROS
CRYSTAL_CONFIG_BUILD_COMMIT="" CRYSTAL_CONFIG_PATH='$ORIGIN/../share/crystal/src' SOURCE_DATE_EPOCH="1672089671"  CRYSTAL_CONFIG_LIBRARY_PATH='$ORIGIN/../lib/crystal' ./bin/crystal build --single-module -D strict_multi_assign --release --progress --threads 16 -Dwithout_interpreter  -o .build/crystal src/compiler/crystal.cr -D without_openssl -D without_zlib
ld: warning: directory not found for option '-L/nix/store/63z68smi2s24nyzhl9l5iv1qpp3rsgn4-crystal-1.6.2-lib/crystal'
ld: warning: dylib (/nix/store/z1d2x7ybr06vi5czzr27vsd5j77sc6qw-libiconv-50/lib/libiconv.dylib) was built for newer macOS version (10.12) than being linked (10.11)
ld: warning: dylib (/nix/store/z1d2x7ybr06vi5czzr27vsd5j77sc6qw-libiconv-50/lib/libiconv-nocharset.dylib) was built for newer macOS version (10.12) than being linked (10.11)
ld: warning: dylib (/nix/store/z1d2x7ybr06vi5czzr27vsd5j77sc6qw-libiconv-50/lib/libcharset.1.dylib) was built for newer macOS version (10.12) than being linked (10.11)
Undefined symbols for architecture x86_64:
  "___darwin_check_fd_set_overflow", referenced from:
      _select_add in libevent.a(select.o)
      _select_del in libevent.a(select.o)
      _select_dispatch in libevent.a(select.o)
ld: symbol(s) not found for architecture x86_64
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
Error: execution of command failed with code: 1: `clang "${@}" -o /private/tmp/nix-build-crystal-1.6.2.drv-0/tmp.QcGXtyzn7v/private-tmp-nix-build-crystal-1.6.2.drv-0-source-src-ecr-process.cr/macro_run  -rdynamic -L/nix/store/63z68smi2s24nyzhl9l5iv1qpp3rsgn4-crystal-1.6.2-lib/crystal -L/nix/store/6yny71ym1icg45rvfwgn6ip5l4bwksq7-crystal-binary-1.2.2/embedded/lib -lgc -L/nix/store/mykvqcspihpk61a8pw0dfnkm615kmksl-libevent-2.1.12/lib -levent -liconv`
make: *** [Makefile:189: .build/crystal] Error 1
builder for '/nix/store/pwlhra7iy35xljqgrb9sqa7i2i4z91m4-crystal-1.6.2.drv' failed with exit code 2
error: build of '/nix/store/pwlhra7iy35xljqgrb9sqa7i2i4z91m4-crystal-1.6.2.drv' failed
```

We can see that the missing `___darwin_check_fd_set_overflow` is there and that clang-11 is used despite the `llvmPackages = llvmPackages_13` in `all-packages.nix`

On top of this branch I attempted to use llvm 13 clang by setting the `CC` env variable:

```
nixpkgs % git diff
diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
index e642e8ee7bc..f8593a2dccf 100644
--- a/pkgs/development/compilers/crystal/default.nix
+++ b/pkgs/development/compilers/crystal/default.nix
@@ -165,6 +165,7 @@ let
         export threads=$NIX_BUILD_CORES
         export CRYSTAL_CACHE_DIR=$TMP
         export MACOSX_DEPLOYMENT_TARGET=10.11
+        export CC=${llvmPackages.clang-unwrapped}/bin/clang
       '';
```

```
nixpkgs % nix-build -A crystal .                      
these derivations will be built:
  /nix/store/d63pfq147brgjdydzp3y0i4x2mf6c89n-crystal-1.6.2.drv
building '/nix/store/d63pfq147brgjdydzp3y0i4x2mf6c89n-crystal-1.6.2.drv'...
unpacking sources
unpacking source archive /nix/store/n5zijddfgjn4vrl0nwl7b7h9190wr5ff-source
source root is source
patching sources
applying patch /nix/store/jf31m11h0h5xpmgzpa2a4j0dm7kjsqyh-tzdata.patch
patching file src/crystal/system/unix/time.cr
configuring
no configure script, doing nothing
building
build flags: -j16 SHELL=/nix/store/2198gb5ws3cyma9cxrx3clq6p83781kc-bash-5.1-p16/bin/bash CRYSTAL_CONFIG_VERSION=1.6.2 progress=1 all docs release=1
Using /nix/store/5axyk93lvvxwzjpsgwrihzmzw4lxm6cm-llvm-13.0.1-dev/bin/llvm-config [version= 13.0.1]
clang++ -c  -o src/llvm/ext/llvm_ext.o src/llvm/ext/llvm_ext.cc -I/nix/store/5axyk93lvvxwzjpsgwrihzmzw4lxm6cm-llvm-13.0.1-dev/include -std=c++14 -stdlib=libc++  -fno-exceptions -D__STDC_CONSTANT_MACROS -D__STDC_FORMAT_MACROS -D__STDC_LIMIT_MACROS
CRYSTAL_CONFIG_BUILD_COMMIT="" CRYSTAL_CONFIG_PATH='$ORIGIN/../share/crystal/src' SOURCE_DATE_EPOCH="1672064457"  CRYSTAL_CONFIG_LIBRARY_PATH='$ORIGIN/../lib/crystal' ./bin/crystal build --single-module -D strict_multi_assign --release --progress --threads 16 -Dwithout_interpreter  -o .build/crystal src/compiler/crystal.cr -D without_openssl -D without_zlib
ld: warning: directory not found for option '-L/nix/store/6ci2jz3hm2q498x5yq2zfd4jih1jhr54-crystal-1.6.2-lib/crystal'
ld: warning: dylib (/nix/store/z1d2x7ybr06vi5czzr27vsd5j77sc6qw-libiconv-50/lib/libiconv.dylib) was built for newer macOS version (10.12) than being linked (10.11)
ld: warning: dylib (/nix/store/z1d2x7ybr06vi5czzr27vsd5j77sc6qw-libiconv-50/lib/libiconv-nocharset.dylib) was built for newer macOS version (10.12) than being linked (10.11)
ld: warning: dylib (/nix/store/z1d2x7ybr06vi5czzr27vsd5j77sc6qw-libiconv-50/lib/libcharset.1.dylib) was built for newer macOS version (10.12) than being linked (10.11)
Undefined symbols for architecture x86_64:
  "___darwin_check_fd_set_overflow", referenced from:
      _select_add in libevent.a(select.o)
      _select_del in libevent.a(select.o)
      _select_dispatch in libevent.a(select.o)
ld: symbol(s) not found for architecture x86_64
clang-13: error: linker command failed with exit code 1 (use -v to see invocation)
Error: execution of command failed with code: 1: `/nix/store/dx1q2d5zh3f45y8amkisy5lbq9b48zsx-clang-13.0.1/bin/clang "${@}" -o /private/tmp/nix-build-crystal-1.6.2.drv-0/tmp.rOLzPfAfOq/private-tmp-nix-build-crystal-1.6.2.drv-0-source-src-ecr-process.cr/macro_run  -rdynamic -L/nix/store/6ci2jz3hm2q498x5yq2zfd4jih1jhr54-crystal-1.6.2-lib/crystal -L/nix/store/6yny71ym1icg45rvfwgn6ip5l4bwksq7-crystal-binary-1.2.2/embedded/lib -lgc -L/nix/store/mykvqcspihpk61a8pw0dfnkm615kmksl-libevent-2.1.12/lib -levent -liconv`
make: *** [Makefile:189: .build/crystal] Error 1
builder for '/nix/store/d63pfq147brgjdydzp3y0i4x2mf6c89n-crystal-1.6.2.drv' failed with exit code 2
error: build of '/nix/store/d63pfq147brgjdydzp3y0i4x2mf6c89n-crystal-1.6.2.drv' failed
```

We can see that `clang-13`  was used instead of `clang-11`, yet the missing `___darwin_check_fd_set_overflow` is still there.

If I downgrade `llvmPackages` to `llvmPackages_10` as follows (to mimic how it was before this PR for x86_64-darwin),

```
% git diff
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3b22223300c..22b4a8ae828 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13889,7 +13889,7 @@ with pkgs;
   };
 
   inherit (callPackages ../development/compilers/crystal {
-    llvmPackages = llvmPackages_13;
+    llvmPackages = llvmPackages_10;
   })
```

I still get the `___darwin_check_fd_set_overflow` error :-(

```
% nix-build -A crystal .
these derivations will be built:
  /nix/store/dafwli8r6akrf6n8hlprazmnlwl9k5a7-crystal-1.6.2.drv
building '/nix/store/dafwli8r6akrf6n8hlprazmnlwl9k5a7-crystal-1.6.2.drv'...
unpacking sources
unpacking source archive /nix/store/n5zijddfgjn4vrl0nwl7b7h9190wr5ff-source
source root is source
patching sources
applying patch /nix/store/jf31m11h0h5xpmgzpa2a4j0dm7kjsqyh-tzdata.patch
patching file src/crystal/system/unix/time.cr
configuring
no configure script, doing nothing
building
build flags: -j16 SHELL=/nix/store/2198gb5ws3cyma9cxrx3clq6p83781kc-bash-5.1-p16/bin/bash CRYSTAL_CONFIG_VERSION=1.6.2 progress=1 all docs release=1
Using /nix/store/081pffb2aa5ksmav3302cx25l160kyiy-llvm-10.0.1-dev/bin/llvm-config [version= 10.0.1]
clang++ -c  -o src/llvm/ext/llvm_ext.o src/llvm/ext/llvm_ext.cc -I/nix/store/081pffb2aa5ksmav3302cx25l160kyiy-llvm-10.0.1-dev/include -std=c++14 -stdlib=libc++  -fno-exceptions -D__STDC_CONSTANT_MACROS -D__STDC_FORMAT_MACROS -D__STDC_LIMIT_MACROS
CRYSTAL_CONFIG_BUILD_COMMIT="" CRYSTAL_CONFIG_PATH='$ORIGIN/../share/crystal/src' SOURCE_DATE_EPOCH="1672093091"  CRYSTAL_CONFIG_LIBRARY_PATH='$ORIGIN/../lib/crystal' ./bin/crystal build --single-module -D strict_multi_assign --release --progress --threads 16 -Dwithout_interpreter  -o .build/crystal src/compiler/crystal.cr -D without_openssl -D without_zlib
ld: warning: directory not found for option '-L/nix/store/9va99kkpm2k5lryf10p1rsbi699q715r-crystal-1.6.2-lib/crystal'
ld: warning: dylib (/nix/store/z1d2x7ybr06vi5czzr27vsd5j77sc6qw-libiconv-50/lib/libiconv.dylib) was built for newer macOS version (10.12) than being linked (10.11)
ld: warning: dylib (/nix/store/z1d2x7ybr06vi5czzr27vsd5j77sc6qw-libiconv-50/lib/libiconv-nocharset.dylib) was built for newer macOS version (10.12) than being linked (10.11)
ld: warning: dylib (/nix/store/z1d2x7ybr06vi5czzr27vsd5j77sc6qw-libiconv-50/lib/libcharset.1.dylib) was built for newer macOS version (10.12) than being linked (10.11)
Undefined symbols for architecture x86_64:
  "___darwin_check_fd_set_overflow", referenced from:
      _select_add in libevent.a(select.o)
      _select_del in libevent.a(select.o)
      _select_dispatch in libevent.a(select.o)
ld: symbol(s) not found for architecture x86_64
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
Error: execution of command failed with code: 1: `clang "${@}" -o /private/tmp/nix-build-crystal-1.6.2.drv-0/tmp.N6TcXL8fwc/private-tmp-nix-build-crystal-1.6.2.drv-0-source-src-ecr-process.cr/macro_run  -rdynamic -L/nix/store/9va99kkpm2k5lryf10p1rsbi699q715r-crystal-1.6.2-lib/crystal -L/nix/store/6yny71ym1icg45rvfwgn6ip5l4bwksq7-crystal-binary-1.2.2/embedded/lib -lgc -L/nix/store/mykvqcspihpk61a8pw0dfnkm615kmksl-libevent-2.1.12/lib -levent -liconv`
make: *** [Makefile:189: .build/crystal] Error 1
builder for '/nix/store/dafwli8r6akrf6n8hlprazmnlwl9k5a7-crystal-1.6.2.drv' failed with exit code 2
error: build of '/nix/store/dafwli8r6akrf6n8hlprazmnlwl9k5a7-crystal-1.6.2.drv' failed
```

I think the problem might be on libevent package actually. The lib is already built and references `___darwin_check_fd_set_overflow` in x86-64_darwin . 

Given that https://github.com/curl/curl/issues/5210 is similar and it was resolved eventually with an xcode upgrade maybe the issue here is how libevent was built on x86-64_darwin initially.

I attempted to change something in the libevent formula to trigger a rebuilt locally

```
% git diff
diff --git a/pkgs/development/libraries/libevent/default.nix b/pkgs/development/libraries/libevent/default.nix
index bd5edec68a0..9f2cc1a2fea 100644
--- a/pkgs/development/libraries/libevent/default.nix
+++ b/pkgs/development/libraries/libevent/default.nix
@@ -20,8 +20,8 @@ stdenv.mkDerivation rec {
     })
   ];
 
-  preConfigure = lib.optionalString (lib.versionAtLeast stdenv.hostPlatform.darwinMinVersion "11") ''
-    MACOSX_DEPLOYMENT_TARGET=10.16
+  preConfigure = ''
+    MACOSX_DEPLOYMENT_TARGET=10.11
   '';
```

Unfortunately, the `___darwin_check_fd_set_overflow` error is still present after that.

I am not sure how to maybe tweak which xcode version should be used.
