From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lispPackages_new: fixed a bunch of packages
Date: Sat, 12 Nov 2022 18:29:21 +0000
Message-ID: <200573.c1312545485@nixpkgs.nixlore.dev>
In-Reply-To: <200573@nixpkgs.nixlore.dev>
References: <200573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200573#issuecomment-1312545485
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with following patch
```patch
diff --git a/pkgs/development/lisp-modules-new/ql.nix b/pkgs/development/lisp-modules-new/ql.nix
index 8e281f6b2c5..36490990e55 100644
--- a/pkgs/development/lisp-modules-new/ql.nix
+++ b/pkgs/development/lisp-modules-new/ql.nix
@@ -53,7 +53,7 @@ let
       nativeLibs = [ openblas ];
     };
     cffi-libffi = pkg: {
-      nativeBuildInputs = [ libffi ];
+      nativeBuildInputs = [ libffi pkg-config ];
       nativeLibs = [ libffi ];
     };
     cl-rabbit = pkg: {
```
it gets a little further on darwin, but still fails
```
building
; compiling file "/nix/store/ghz8dmxx4hahlzzq5kpxd18alm1mzigh-source/libffi/libffi.lisp" (written 01 JAN 1970 12:00:01 AM):

; wrote /private/tmp/nix-build-cffi-libffi-0.24.1.drv-0/source/libffi/libffi-tmpGHU3ALSV.fasl
; compilation finished in 0:00:00.001
; pkg-config libffi --cflags
-I/nix/store/hnpbq34ak4r9xa4zaxn8pmzdsmbs2xkf-libffi-3.4.4-dev/include
; clang -o /private/tmp/nix-build-cffi-libffi-0.24.1.drv-0/source/libffi/libffi-types__grovel-tmpAAURSO1.o -c -g -Wall -Wundef -Wsign-compare -Wpointer-arith -O3 -g -Wall -fdollars-in-identifiers -mmacosx-version-min=10.6 -D_DARWIN_USE_64_BIT_INODE -arch x86_64 -fno-omit-frame-pointer -I/opt/local/include/ -I/nix/store/hnpbq34ak4r9xa4zaxn8pmzdsmbs2xkf-libffi-3.4.4-dev/include -fPIC -I/nix/store/lacv9ayg6kvyghrh7kh3vm4rgys2nhzc-cffi-grovel-0.24.1/ /private/tmp/nix-build-cffi-libffi-0.24.1.drv-0/source/libffi/libffi-types__grovel.c
/private/tmp/nix-build-cffi-libffi-0.24.1.drv-0/source/libffi/libffi-types__grovel.c:6:10: fatal error: 'ffi/ffi.h' file not found
#include <ffi/ffi.h>
         ^~~~~~~~~~~
1 error generated.
```
`ffi.h` exists directly under `/nix/store/hnpbq34ak4r9xa4zaxn8pmzdsmbs2xkf-libffi-3.4.4-dev/include` so not as `ffi/ffi.h`
