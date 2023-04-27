From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc13, gccgo13, gfortran13, gnat13: init at 13.1.0
Date: Thu, 27 Apr 2023 09:45:34 +0000
Message-ID: <228388.c1525297448@nixpkgs.nixlore.dev>
In-Reply-To: <228388@nixpkgs.nixlore.dev>
References: <228388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228388#issuecomment-1525297448
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same failure for `pkgsCross.aarch64-multiplatform.gcc13` on `x86_64-linux`.

```
In file included from ../../../gcc-13.1.0/libgcc/soft-fp/extendbfsf2.c:31:
../../../gcc-13.1.0/libgcc/soft-fp/brain.h:62:1: error: unable to emulate 'BF'
   62 | typedef float BFtype __attribute__ ((mode (BF)));
      | ^~~~~~~
make[2]: *** [../../../gcc-13.1.0/libgcc/shared-object.mk:14: extendbfsf2.o] Error 1
make[2]: *** Waiting for unfinished jobs....
In file included from ../../../gcc-13.1.0/libgcc/soft-fp/truncdfbf2.c:30:
../../../gcc-13.1.0/libgcc/soft-fp/brain.h:62:1: error: unable to emulate 'BF'
   62 | typedef float BFtype __attribute__ ((mode (BF)));
      | ^~~~~~~
make[2]: *** [../../../gcc-13.1.0/libgcc/shared-object.mk:14: truncdfbf2.o] Error 1
In file included from ../../../gcc-13.1.0/libgcc/soft-fp/trunctfbf2.c:30:
../../../gcc-13.1.0/libgcc/soft-fp/brain.h:62:1: error: unable to emulate 'BF'
   62 | typedef float BFtype __attribute__ ((mode (BF)));
      | ^~~~~~~
make[2]: *** [../../../gcc-13.1.0/libgcc/shared-object.mk:14: trunctfbf2.o] Error 1
make[2]: Leaving directory '/build/build/aarch64-unknown-linux-gnu/libgcc'
make[1]: *** [Makefile:14026: all-target-libgcc] Error 2
make[1]: Leaving directory '/build/build'
make: *** [Makefile:1040: all] Error 2
```
