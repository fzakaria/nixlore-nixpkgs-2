From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `bootstrapFiles` should be updated periodically to avoid arcane bugs in stale binaries
Date: Sun, 22 Oct 2023 11:21:36 +0000
Message-ID: <253713.c1774066862@nixpkgs.nixlore.dev>
In-Reply-To: <253713@nixpkgs.nixlore.dev>
References: <253713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253713#issuecomment-1774066862
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> just one unfixed issue.

I don't think `s390` is special. I see `libgcc` failures on `ppc32` and `alpha`. I managed to use both in the recent past.

$ NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix build -f. stdenv --arg crossSystem '{ config = "powerpc-unknown-linux-gnu"; }'
...
/nix/store/zv27y5p2a9gx4nkd8y7xrfyy2qsf61nv-powerpc-unknown-linux-gnu-binutils-2.40/bin/powerpc-unknown-linux-gnu-ld: _ctors_s.o:/build/build/powerpc-unknown-linux-g
nu/libgcc/../../../gcc-12.3.0/libgcc/libgcc2.c:2449: multiple definition of `__DTOR_LIST__'; /build/build/./gcc/ecrti.o:(.dtors+0x0): first defined here
/nix/store/zv27y5p2a9gx4nkd8y7xrfyy2qsf61nv-powerpc-unknown-linux-gnu-binutils-2.40/bin/powerpc-unknown-linux-gnu-ld: _ctors_s.o:/build/build/powerpc-unknown-linux-g
nu/libgcc/../../../gcc-12.3.0/libgcc/libgcc2.c:2448: multiple definition of `__CTOR_LIST__'; /build/build/./gcc/ecrti.o:(.ctors+0x0): first defined here
/nix/store/zv27y5p2a9gx4nkd8y7xrfyy2qsf61nv-powerpc-unknown-linux-gnu-binutils-2.40/bin/powerpc-unknown-linux-gnu-ld: warning: /build/build/./gcc/ecrtn.o: missing .n
ote.GNU-stack section implies executable stack
/nix/store/zv27y5p2a9gx4nkd8y7xrfyy2qsf61nv-powerpc-unknown-linux-gnu-binutils-2.40/bin/powerpc-unknown-linux-gnu-ld: NOTE: This behaviour is deprecated and will be
removed in a future version of the linker
/nix/store/zv27y5p2a9gx4nkd8y7xrfyy2qsf61nv-powerpc-unknown-linux-gnu-binutils-2.40/bin/powerpc-unknown-linux-gnu-ld: warning: ./libgcc_s.so.1.tmp has a LOAD segment
 with RWX permissions
collect2: error: ld returned 1 exit status
make[1]: *** [Makefile:995: libgcc_s.so] Error 1
make[1]: Leaving directory '/build/build/powerpc-unknown-linux-gnu/libgcc'
make: *** [Makefile:12949: all-target-libgcc] Error 2

$NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix build -f. stdenv --arg crossSystem '{ config = "alpha-unknown-linux-gnu"; }'
...
       > make[1]: *** No rule to make target '../../../gcc-12.3.0/libgcc/config/alpha/crti.S', needed by 'crti.o'.  Stop.
       > make[1]: *** Waiting for unfinished jobs....
       > /nix/store/lf0wpjrj8yx4gsmw2s3xfl58ixmqk8qa-bash-5.2-p15/bin/bash ../../../gcc-12.3.0/libgcc/../move-if-change tmp-libgcc_tm.h libgcc_tm.h
       > echo timestamp > libgcc_tm.stamp
       > make[1]: Leaving directory '/build/build/alpha-unknown-linux-gnu/libgcc'
       > make: *** [Makefile:12952: all-target-libgcc] Error 2
       For full logs, run 'nix log /nix/store/icg5iq2h3xd09vpdslky01bz3l67xzvm-alpha-unknown-linux-gnu-stage-static-gcc-12.3.0.drv'.
