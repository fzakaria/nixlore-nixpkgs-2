From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] duckdb: 0.8.1 -> 0.9.0
Date: Tue, 26 Sep 2023 14:01:43 +0000
Message-ID: <257452.c1735605836@nixpkgs.nixlore.dev>
In-Reply-To: <257452@nixpkgs.nixlore.dev>
References: <257452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257452#issuecomment-1735605836
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CC'ing maintainers: @costrouc @cpcloud

I haven't gone through the release to see if there are extra features that we should enable: figured it was useful just to bump the version initially and check everything still works.

I get a failure in `nix-review` locally because the duckdb Common Lisp package (`cl-duckdb`, maintainer @ak-coram) doesn't build on my M2 Mac — I think the fault lies in `cffi-libffi` though, not the binding itself:
```
* LOAD-SYSTEMS
* ; compiling file "/nix/store/vdli1g6yiwp0xcaiw9qs44xnphnrgnby-source/libffi/libffi.lisp" (written 01 JAN 1970 12:00:01 AM):

; wrote /private/tmp/nix-build-cffi-libffi-20230618-git.drv-0/source/libffi/libffi-tmpGHU3ALSV.fasl
; compilation finished in 0:00:00.003
; pkg-config libffi --cflags
; ERROR: Couldn't execute "pkg-config": No such file or directory


; Attempting to continue anyway.
; clang -o /private/tmp/nix-build-cffi-libffi-20230618-git.drv-0/source/libffi/libffi-types__grovel-tmpAAURSO1.o -c -g -Wall -Wundef -Wsign-compare -Wpointer-arith -O3 -g -Wall -fdollars-in-identifiers -fno-omit-frame-pointer -I/opt/local/include/ -fPIC -I/nix/store/saf0bvf2gn4m8sqpzsw17vd0fhlmh7fs-cffi-grovel-20230618-git/ /private/tmp/nix-build-cffi-libffi-20230618-git.drv-0/source/libffi/libffi-types__grovel.c
/private/tmp/nix-build-cffi-libffi-20230618-git.drv-0/source/libffi/libffi-types__grovel.c:6:10: fatal error: 'ffi/ffi.h' file not found
#include <ffi/ffi.h>
         ^~~~~~~~~~~
1 error generated.
;
; compilation unit aborted
;   caught 1 fatal ERROR condition
BUILD FAILED: Subprocess #<UIOP/LAUNCH-PROGRAM:PROCESS-INFO {7006E27143}>
 with command ("clang" "-o"
               "/private/tmp/nix-build-cffi-libffi-20230618-git.drv-0/source/libffi/libffi-types__grovel-tmpAAURSO1.o"
               "-c" "-g" "-Wall" "-Wundef" "-Wsign-compare" "-Wpointer-arith"
               "-O3" "-g" "-Wall" "-fdollars-in-identifiers"
               "-fno-omit-frame-pointer" "-I/opt/local/include/" "-fPIC"
               "-I/nix/store/saf0bvf2gn4m8sqpzsw17vd0fhlmh7fs-cffi-grovel-20230618-git/"
               "/private/tmp/nix-build-cffi-libffi-20230618-git.drv-0/source/libffi/libffi-types__grovel.c")
 exited with error code 1
```
