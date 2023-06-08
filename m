From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yosys: 0.29 -> 0.30
Date: Thu, 08 Jun 2023 11:44:07 +0000
Message-ID: <236494.c1582431678@nixpkgs.nixlore.dev>
In-Reply-To: <236494@nixpkgs.nixlore.dev>
References: <236494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236494#issuecomment-1582431678
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[100%] Building yosys

  Build successful.

'./yosys-abc' -> '/nix/store/fz6zvx79q9lgdzx0p820db1d7lqjphrg-abc-verifier-unstable-2023-02-23/bin/abc'
buildPhase completed in 3 minutes 48 seconds
running tests
check flags: -j8 SHELL=/nix/store/f2fi9x1fnwly702yqdlsjhy46pcgz5vi-bash-5.2-p15/bin/bash PREFIX=/nix/store/3ylzzagg57za030ss0q312i344h6y12c-yosys-0.30 VERBOSE=y test
[Makefile.conf] CONFIG := clang
[Makefile.conf] ABCEXTERNAL = /nix/store/fz6zvx79q9lgdzx0p820db1d7lqjphrg-abc-verifier-unstable-2023-02-23/bin/abc
cd tests/simple && bash run-test.sh ""
make[1]: Entering directory '/private/tmp/nix-build-yosys-0.30.drv-0/source/tests/simple'
+ clang -Wall -o /private/tmp/nix-build-yosys-0.30.drv-0/source/tests/tools/cmp_tbdata /private/tmp/nix-build-yosys-0.30.drv-0/source/tests/tools/cmp_tbdata.c
+ clang -Wall -o /private/tmp/nix-build-yosys-0.30.drv-0/source/tests/tools/cmp_tbdata /private/tmp/nix-build-yosys-0.30.drv-0/source/tests/tools/cmp_tbdata.c
+ clang -Wall -o /private/tmp/nix-build-yosys-0.30.drv-0/source/tests/tools/cmp_tbdata /private/tmp/nix-build-yosys-0.30.drv-0/source/tests/tools/cmp_tbdata.c
+ clang -Wall -o /private/tmp/nix-build-yosys-0.30.drv-0/source/tests/tools/cmp_tbdata /private/tmp/nix-build-yosys-0.30.drv-0/source/tests/tools/cmp_tbdata.c
+ clang -Wall -o /private/tmp/nix-build-yosys-0.30.drv-0/source/tests/tools/cmp_tbdata /private/tmp/nix-build-yosys-0.30.drv-0/source/tests/tools/cmp_tbdata.c
+ clang -Wall -o /private/tmp/nix-build-yosys-0.30.drv-0/source/tests/tools/cmp_tbdata /private/tmp/nix-build-yosys-0.30.drv-0/source/tests/tools/cmp_tbdata.c
+ clang -Wall -o /private/tmp/nix-build-yosys-0.30.drv-0/source/tests/tools/cmp_tbdata /private/tmp/nix-build-yosys-0.30.drv-0/source/tests/tools/cmp_tbdata.c
+ clang -Wall -o /private/tmp/nix-build-yosys-0.30.drv-0/source/tests/tools/cmp_tbdata /private/tmp/nix-build-yosys-0.30.drv-0/source/tests/tools/cmp_tbdata.c
libc++abi: terminating with uncaught exception of type std::runtime_error: opening input file: No such file or directory
/nix/store/065rv9vqknm20xqrylz7fmmvq6azsagi-post-link-sign-hook: line 4: 57848 Abort trap: 6           CODESIGN_ALLOCATE=codesign_allocate /nix/store/37yhd1z0xw2rpdy5g4k526h1a87i8qm0-sigtool-0.1.3/bin/codesign -f -s - "$linkerOutput"
libc++abi: terminating with uncaught exception of type std::runtime_error: stat of /private/tmp/nix-build-yosys-0.30.drv-0/source/tests/tools/cmp_tbdata failed: No such file or directory
clang-11: error: linker command failed with exit code 134 (use -v to see invocation)
/nix/store/065rv9vqknm20xqrylz7fmmvq6azsagi-post-link-sign-hook: line 4: 57849 Abort trap: 6           CODESIGN_ALLOCATE=codesign_allocate /nix/store/37yhd1z0xw2rpdy5g4k526h1a87i8qm0-sigtool-0.1.3/bin/codesign -f -s - "$linkerOutput"
clang-11: error: linker command failed with exit code 134 (use -v to see invocation)
make[1]: *** [../tools/autotest.mk:10: case_expr_extend.sv] Error 1
make[1]: *** Waiting for unfinished jobs....
make[1]: *** [../tools/autotest.mk:10: asgn_binop.sv] Error 1
Test: local_loop_var -> ok
Test: case_expr_query -> ok
Test: lesser_size_cast -> ok
Test: implicit_ports -> ok
Test: arrays02 -> ok
Test: defvalue -> ok
make[1]: Leaving directory '/private/tmp/nix-build-yosys-0.30.drv-0/source/tests/simple'
make: *** [Makefile:843: test] Error 2
```

Looks like `doCheck = !(stdenv.isDarwin && stdenv.isAarch64)` should suffice.
