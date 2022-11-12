From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lispPackages_new: fixed a bunch of packages
Date: Sat, 12 Nov 2022 18:06:59 +0000
Message-ID: <200573.c1312540901@nixpkgs.nixlore.dev>
In-Reply-To: <200573@nixpkgs.nixlore.dev>
References: <200573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200573#issuecomment-1312540901
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on x86_64-darwin and aarch64-darwin `lispPackages_new.sbclPackages.gsll` gets an error though (cffi-libffi dependency fails)
```
; wrote /private/tmp/nix-build-cffi-libffi-0.24.1.drv-0/source/libffi/libffi-tmpGHU3ALSV.fasl
; compilation finished in 0:00:00.001
; pkg-config libffi --cflags
; ERROR: Couldn't execute "pkg-config": No such file or directory


; Attempting to continue anyway.
; clang -o /private/tmp/nix-build-cffi-libffi-0.24.1.drv-0/source/libffi/libffi-types__grovel-tmpAAURSO1.o -c -g -Wall -Wundef -Wsign-compare -Wpointer-arith -O3 -g -Wall -fdollars-in-identifiers -mmacosx-version-min=10.6 -D_DARWIN_USE_64_BIT_INODE -arch x86_64 -fno-omit-frame-pointer -I/opt/local/include/ -fPIC -I/nix/store/lacv9ayg6kvyghrh7kh3vm4rgys2nhzc-cffi-grovel-0.24.1/ /private/tmp/nix-build-cffi-libffi-0.24.1.drv-0/source/libffi/libffi-types__grovel.c
/private/tmp/nix-build-cffi-libffi-0.24.1.drv-0/source/libffi/libffi-types__grovel.c:6:10: fatal error: 'ffi/ffi.h' file not found
#include <ffi/ffi.h>
         ^~~~~~~~~~~
```
