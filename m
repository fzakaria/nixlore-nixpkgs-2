From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sbclPackages.gsll: mark as broken
Date: Wed, 09 Nov 2022 18:00:31 +0000
Message-ID: <200285.c1309143854@nixpkgs.nixlore.dev>
In-Reply-To: <200285@nixpkgs.nixlore.dev>
References: <200285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200285#issuecomment-1309143854
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right, I used `nativeInputs=` rather than `nativeLibs=` first. Now the error is different
```
building
; compiling file "/nix/store/zyac8y9jc298f84rhwxr2xp6q0vvadkj-source/init/init.lisp" (written 01 JAN 1970 12:00:01 AM):

; wrote /build/source/init/init-tmpGHU3ALSV.fasl
; compilation finished in 0:00:00.013
; gcc -o /build/source/init/libgsl-unix__grovel-tmpAAURSO1.o -c -g -Wall -Wundef -Wsign-compare -Wpointer-arith -O3 -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -D_FILE_OFFSET_BITS=64 -Wunused-parameter -fno-omit-frame-pointer -momit-leaf-frame-pointer -fPIC -I/nix/store/7nywk87zbd9mwmz78rpalzzixa8fq757-cffi-grovel-0.24.1/ /build/source/init/libgsl-unix__grovel.c
/build/source/init/libgsl-unix__grovel.c:7:10: fatal error: gsl/gsl_integration.h: No such file or directory
    7 | #include <gsl/gsl_integration.h>
      |          ^~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
Unhandled CFFI-GROVEL:GROVEL-ERROR in thread #<error printing a SB-THREAD:THREAD: #<PRINT-NOT-READABLE {10044A18F3}>>: Subprocess #<UIOP/LAUNCH-PROGRAM::PROCESS-INFO {10044950C3}>
 with command ("gcc" "-o" "/build/source/init/libgsl-unix__grovel-tmpAAURSO1.o" "-c" "-g" "-Wall" "-Wundef" "-Wsign-compare" "-Wpointer-arith" "-O3" "-D_LARGEFILE_SOURCE" "-D_LARGEFILE64_SOURCE" "-D_FILE_OFFSET_BITS=64" "-Wunused-parameter" "-fno-omit-frame-pointer" "-momit-leaf-frame-pointer" "-fPIC" "-I/nix/store/7nywk87zbd9mwmz78rpalzzixa8fq757-cffi-grovel-0.24.1/" "/build/source/init/libgsl-unix__grovel.c")
 exited with error code 1
```
but that header exists at `/nix/store/rf4lq6rywjjyj70msallqrnrmhf0anjq-gsl-2.7.1/include/gsl/gsl_integration.h`
