From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/47] Python: further migrate packages from 2 to 3
Date: Sat, 31 Jul 2021 23:09:16 +0000
Message-ID: <131719.c890414890@nixpkgs.nixlore.dev>
In-Reply-To: <131719@nixpkgs.nixlore.dev>
References: <131719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131719#issuecomment-890414890
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In `pkgs/applications/science/math/sage/default.nix`, we do
```
  maxima-ecl = pkgs.maxima-ecl.override {
    ecl = pkgs.ecl.override {
      useBoehmgc = true;
    };
  };
```
`ecl` adds `boehmgc` to its `propagatedBuildInputs` when `useBoehmgc == true`. Unfortunately, this overridden version of `maxima-ecl` does not work anymore. Vanilla `maxima-ecl`, as expected, uses `ecl` to compile Lisp files. When `ecl` was compiled with `useBoehmgc == true`, this is done by generating C files that use boehmgc's headers and compiling those files with `gcc`. Since this PR landed, this last step (in the context of building `maxima-ecl`) fails to find the right headers:
```
;;;
;;; Compiling /build/maxima-5.44.0/src/maxima-package.lisp.
;;; OPTIMIZE levels: Safety=2, Space=0, Speed=3, Debug=2
;;;
;;; End of Pass 1.
;;; Internal error:
;;;   ** Error code 1 when executing
;;; (EXT:RUN-PROGRAM "gcc" ("-I." "-I/nix/store/v8k8wdlgcx6dl4a5v1rplsy89dyhlndj-ecl-21.2.1/include/" "-I/nix/store/sipixdr4j94crffvl069mi94v7kyvqzv-gmp-6.2.1-dev/include" "-I/nix/store/w0v6cyzyhws18dahnv94bb0l0h6yf7zv-libffi-3.4.2-dev/include" "-D_GNU_SOURCE" "-D_FILE_OFFSET_BITS=64" "-g" "-O2" "-fPIC" "-Dlinux" "-O2" "-c" "binary-ecl/maxima-package.c" "-o" "binary-ecl/maxima-package.o")):
;;; In file included from /nix/store/v8k8wdlgcx6dl4a5v1rplsy89dyhlndj-ecl-21.2.1/include/ecl/ecl.h:37,
;;;                  from /nix/store/v8k8wdlgcx6dl4a5v1rplsy89dyhlndj-ecl-21.2.1/include/ecl/ecl-cmp.h:36,
;;;                  from binary-ecl/maxima-package.c:5:
;;; /nix/store/v8k8wdlgcx6dl4a5v1rplsy89dyhlndj-ecl-21.2.1/include/ecl/config.h:79:11: fatal error: gc/gc.h: No such file or directory
;;;    79 | # include "gc/gc.h"
;;;       |           ^~~~~~~~~
;;; compilation terminated.
```
Adding `lisp-compiler` to `maxima`'s `buildInputs` as well as `nativeBuildInputs` makes things succeed but does not feel like a correct solution. What is a good way to make `maxima-ecl` with `useBoehmgc == true` automatically propagate the `boehmgc` dependency to `ecl`'s users? If anyone wants to reproduce this problem, just run:
```
nix-build -E 'with (import <nixpkgs> {}); maxima-ecl.override { ecl = ecl.override { useBoehmgc = true; }; }'
```
