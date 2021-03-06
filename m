From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages: recurse into all ocamlPackages sets
Date: Sat, 06 Mar 2021 16:26:43 +0000
Message-ID: <115246.c791982227@nixpkgs.nixlore.dev>
In-Reply-To: <115246@nixpkgs.nixlore.dev>
References: <115246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115246#issuecomment-791982227
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

notes for a follow up PR:

build failures:

- ocaml-magick-0.34
probably requires a magick downgrade:
```
error: build of '/nix/store/f38w27g3pf29n48d87d7vi6jx20iy4ml-ocaml-magick-0.34.drv' on 'ssh://rose.r' failed: error: --- Error --- nix-daemon                                               builder for '/nix/store/f38w27g3pf29n48d87d7vi6jx20iy4ml-ocaml-magick-0.34.drv' failed with exit code 2; last 10 log lines:                                                                   building                                                                                                                                                                                    build flags: SHELL=/nix/store/f7jzmxq9bpbxsg69cszx56mw14n115n5-bash-4.4-p23/bin/bash                                                                                                        ocamlc -c magick.mli                                                                                                                                                                        ocamlc -c magick.ml                                                                                                                                                                         gcc -fPIC -c -I"/nix/store/360abrjvwcv7q5f2gzdgma0jyvxk626k-ocaml-4.01.0/lib/ocaml" -fopenmp -DMAGICKCORE_HDRI_ENABLE=1 -DMAGICKCORE_QUANTUM_DEPTH=16 -I/nix/store/x0lhmcgl804nvq487ijwcbrcgcdv0myd-imagemagick-7.0.10-61-dev/include/ImageMagick-7 imagemagick_wrap.c                                                                                                                  imagemagick_wrap.c:60:10: fatal error: magick/ImageMagick.h: No such file or directory                                                                                                         60 | #include <magick/ImageMagick.h>                                                                                                                                                           |          ^~~~~~~~~~~~~~~~~~~~~~                                                                                                                                                     compilation terminated.                                                                                                                                                                     make: *** [Makefile:45: imagemagick_wrap.o] Error 1
```
- ocaml4.12.0-batteries
```
  /bin/sh: tput: not found
  + ocamlfind ocamlc -c -g -bin-annot -safe-string -no-alias-deps -strict-sequence -w -3 -package bigarray,num,str -package bytes -I src -I build -I benchsuite -I testsuite -I qtest -o src/batGc.cmi src/batGc.mli
  File "src/batGc.mliv", lines 423-435, characters 4-7:
  Error: This variant or record definition does not match that of type
           Gc.Memprof.allocation
         Fields number 3 have different names, source and unmarshalled.
  Command exited with code **2.c**
```
- ocaml4.12.0-extlib-1.7.7
```
  Error: This expression has type
           ('a -> 'a -> int) -> 'a list -> 'a list -> int
         but an expression was expected of type
           ('a -> 'a -> int) -> ('a -> 'a -> int) -> int
         Type 'a list is not compatible with type 'a -> 'a -> int
  make[1]: *** [Makefile:50: extList.cmo] Error 2
  make[1]: Leaving directory '/build/extlib-1.7.7/src
```
- ocaml4.02.3-wasm
```
  File "exec/float.ml", line 364, characters 31-35:
  Error: invalid format "%h": at character number 1, invalid conversion "%h"
  Command exited with code 2.
  make: *** [Makefile:66: main.native] Error 10
```
- ocaml4.12.0-js_of_ocaml-compiler
```
  File "compiler/lib/ocaml_compiler.ml", line 42, characters 6-19:
42 |   | ((Const_pointer i)[@ifnot BUCKLESCRIPT]) -> Int (Int32.of_int_warning_on_overflow i)
^^^^^^^^^^^^^                                                                                                                                                                    Error: This variant pattern is expected to have type
```
- ocaml4.12.0-merlin
```
  File "_build/.dune/default/src/ocaml/utils/dune", line 2, characters 13-25:
  2 | (copy_files# 412/*.ml{,i})
                   ^^^^^^^^^^^^
  Error: Cannot find directory: src/ocaml/utils/412
```
Downloads fail for:
- estring-1.3
- labltk-8.06.2
- labltk-8.06.3
- labltk-8.06.4
- labltk-8.06.5
- rope-0.5
