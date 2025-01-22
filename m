From: "chivay" <chivay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Enable PIE by default
Date: Wed, 22 Jan 2025 22:45:48 +0000
Message-ID: <252310.c2608422064@nixpkgs.nixlore.dev>
In-Reply-To: <252310@nixpkgs.nixlore.dev>
References: <252310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252310#issuecomment-2608422064
X-GitHub-Login: chivay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From a quick test, seems non-trivial. After adding: 
```diff
diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
index 25d4f1f53bae..83cd78f49fce 100644
--- a/pkgs/development/compilers/gcc/common/configure-flags.nix
+++ b/pkgs/development/compilers/gcc/common/configure-flags.nix
@@ -161,6 +161,7 @@ let
       "--without-included-gettext"
       "--with-system-zlib"
       "--enable-static"
+      "--enable-default-pie"
       "--enable-languages=${
         lib.concatStringsSep ","
           (  lib.optional langC        "c"
 ```
 
 I'm getting a build failure in xgcc during configure stage
 
 ```
...
 checking whether /build/build/./gcc/xgcc -B/build/build/./gcc/ -O2 -I/nix/store/137sa1w4glbbs69bv1xidc3v2vxwhg93-bootstrap-stage0-glibc-bootstrapFiles/include -B/nix/store/137sa1w4glbbs69bv>
checking for /build/build/./gcc/xgcc -B/build/build/./gcc/ -O2 -I/nix/store/137sa1w4glbbs69bv1xidc3v2vxwhg93-bootstrap-stage0-glibc-bootstrapFiles/include -B/nix/store/137sa1w4glbbs69bv1xid>
checking how to run the C preprocessor... /build/build/./gcc/xgcc -B/build/build/./gcc/ -O2 -I/nix/store/137sa1w4glbbs69bv1xidc3v2vxwhg93-bootstrap-stage0-glibc-bootstrapFiles/include -B/ni>
checking for special C compiler options needed for large files... no
checking for _FILE_OFFSET_BITS value needed for large files... no
checking size of double... 8
checking size of long double... g++  -fPIE  -o g++-mapper-server server.o resolver.o ../libcody/libcody.a ../libiberty/pic/libiberty.a
/nix/store/razasrvdg7ckplfmvdxv4ia3wbayr94s-bootstrap-tools/bin/ld: cannot find ../libiberty/pic/libiberty.a: No such file or directory
...
 ```
