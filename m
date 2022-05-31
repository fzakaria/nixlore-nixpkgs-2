From: "gracicot" <gracicot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emscripten: 3.0.0 -> 3.1.12
Date: Tue, 31 May 2022 16:37:30 +0000
Message-ID: <175358.c1142368302@nixpkgs.nixlore.dev>
In-Reply-To: <175358@nixpkgs.nixlore.dev>
References: <175358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175358#issuecomment-1142368302
X-GitHub-Login: gracicot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The checks for binaryen don't seem to work on darwin-x86_64. Here's the error output:
```
[ running validation tests... ]

executing:  /private/tmp/nix-build-binaryen-108.drv-0/source/build/bin/wasm-as /private/tmp/nix-build-binaryen-108.drv-0/source/test/validator/invalid_export.wast -o a.wasm
executing:  /private/tmp/nix-build-binaryen-108.drv-0/source/build/bin/wasm-as /private/tmp/nix-build-binaryen-108.drv-0/source/test/validator/invalid_import.wast -o a.wasm
executing:  /private/tmp/nix-build-binaryen-108.drv-0/source/build/bin/wasm-as --validate=web /private/tmp/nix-build-binaryen-108.drv-0/source/test/validator/invalid_export.wast -o a.wasm
[wasm-validator error in module] i64 == i64: Exported function must not have i64 results, on
export64
Fatal: Error: input module is not valid.

executing:  /private/tmp/nix-build-binaryen-108.drv-0/source/build/bin/wasm-as --validate=web /private/tmp/nix-build-binaryen-108.drv-0/source/test/validator/invalid_import.wast -o a.wasm
[wasm-validator error in module] i64 == i64: Imported function must not have i64 parameters, on
bad
Fatal: Error: input module is not valid.

executing:  /private/tmp/nix-build-binaryen-108.drv-0/source/build/bin/wasm-as --validate=none /private/tmp/nix-build-binaryen-108.drv-0/source/test/validator/invalid_return.wast -o a.wasm
executing:  /private/tmp/nix-build-binaryen-108.drv-0/source/build/bin/wasm-as /private/tmp/nix-build-binaryen-108.drv-0/source/test/validator/invalid_number.wast -o a.wasm
[parse exception: invalid i64 format]Fatal: error in parsing input

[ checking native example testcases...]

build:  clang /private/tmp/nix-build-binaryen-108.drv-0/source/test/example/c-api-hello-world.c -c -o example.o -I/private/tmp/nix-build-binaryen-108.drv-0/source/src -g -L/private/tmp/nix-build-binaryen-108.drv-0/source/build/lib -pthread
clang-11: warning: argument unused during compilation: '-L/private/tmp/nix-build-binaryen-108.drv-0/source/build/lib' [-Wunused-command-line-argument]
   /private/tmp/nix-build-binaryen-108.drv-0/source/test/example/c-api-hello-world.c /private/tmp/nix-build-binaryen-108.drv-0/source/test/example/c-api-hello-world.c /private/tmp/nix-build-binaryen-108.drv-0/source/test/example/c-api-hello-world.txt
link:  clang++ -std=c++17 example.o -L/private/tmp/nix-build-binaryen-108.drv-0/source/build/lib -lbinaryen -I/private/tmp/nix-build-binaryen-108.drv-0/source/t -g -pthread -o example -Wl,-rpath,/private/tmp/nix-build-binaryen-108.drv-0/source/build/lib
run... example
build:  clang /private/tmp/nix-build-binaryen-108.drv-0/source/test/example/c-api-kitchen-sink.c -c -o example.o -I/private/tmp/nix-build-binaryen-108.drv-0/source/src -g -L/private/tmp/nix-build-binaryen-108.drv-0/source/build/lib -pthread
clang-11: warning: argument unused during compilation: '-L/private/tmp/nix-build-binaryen-108.drv-0/source/build/lib' [-Wunused-command-line-argument]
/private/tmp/nix-build-binaryen-108.drv-0/source/test/example/c-api-kitchen-sink.c:190:41: warning: format specifies type 'int' but the argument has type 'BinaryenType' (aka 'unsigned long') [-Wformat]
  printf("  // BinaryenTypeNone: %d\n", none);
                                 ~~     ^~~~
                                 %lu
/private/tmp/nix-build-binaryen-108.drv-0/source/test/example/c-api-kitchen-sink.c:196:48: warning: format specifies type 'int' but the argument has type 'BinaryenType' (aka 'unsigned long') [-Wformat]
  printf("  // BinaryenTypeUnreachable: %d\n", unreachable);
                                        ~~     ^~~~~~~~~~~
                                        %lu
/private/tmp/nix-build-binaryen-108.drv-0/source/test/example/c-api-kitchen-sink.c:202:42: warning: format specifies type 'int' but the argument has type 'BinaryenType' (aka 'unsigned long') [-Wformat]
  printf("  // BinaryenTypeInt32: %d\n", i32);
                                  ~~     ^~~
                                  %lu
/private/tmp/nix-build-binaryen-108.drv-0/source/test/example/c-api-kitchen-sink.c:208:42: warning: format specifies type 'int' but the argument has type 'BinaryenType' (aka 'unsigned long') [-Wformat]
  printf("  // BinaryenTypeInt64: %d\n", i64);
                                  ~~     ^~~
                                  %lu
/private/tmp/nix-build-binaryen-108.drv-0/source/test/example/c-api-kitchen-sink.c:214:44: warning: format specifies type 'int' but the argument has type 'BinaryenType' (aka 'unsigned long') [-Wformat]
  printf("  // BinaryenTypeFloat32: %d\n", f32);
                                    ~~     ^~~
                                    %lu
/private/tmp/nix-build-binaryen-108.drv-0/source/test/example/c-api-kitchen-sink.c:220:44: warning: format specifies type 'int' but the argument has type 'BinaryenType' (aka 'unsigned long') [-Wformat]
  printf("  // BinaryenTypeFloat64: %d\n", f64);
                                    ~~     ^~~
                                    %lu
/private/tmp/nix-build-binaryen-108.drv-0/source/test/example/c-api-kitchen-sink.c:226:43: warning: format specifies type 'int' but the argument has type 'BinaryenType' (aka 'unsigned long') [-Wformat]
  printf("  // BinaryenTypeVec128: %d\n", v128);
                                   ~~     ^~~~
                                   %lu
/private/tmp/nix-build-binaryen-108.drv-0/source/test/example/c-api-kitchen-sink.c:232:44: warning: format specifies type 'int' but the argument has type 'BinaryenType' (aka 'unsigned long') [-Wformat]
  printf("  // BinaryenTypeFuncref: %d\n", funcref);
                                    ~~     ^~~~~~~
                                    %lu
/private/tmp/nix-build-binaryen-108.drv-0/source/test/example/c-api-kitchen-sink.c:238:46: warning: format specifies type 'int' but the argument has type 'BinaryenType' (aka 'unsigned long') [-Wformat]
  printf("  // BinaryenTypeExternref: %d\n", externref);
                                      ~~     ^~~~~~~~~
                                      %lu
/private/tmp/nix-build-binaryen-108.drv-0/source/test/example/c-api-kitchen-sink.c:244:43: warning: format specifies type 'int' but the argument has type 'BinaryenType' (aka 'unsigned long') [-Wformat]
  printf("  // BinaryenTypeAnyref: %d\n", anyref);
                                   ~~     ^~~~~~
                                   %lu
/private/tmp/nix-build-binaryen-108.drv-0/source/test/example/c-api-kitchen-sink.c:250:42: warning: format specifies type 'int' but the argument has type 'BinaryenType' (aka 'unsigned long') [-Wformat]
  printf("  // BinaryenTypeEqref: %d\n", eqref);
                                  ~~     ^~~~~
                                  %lu
/private/tmp/nix-build-binaryen-108.drv-0/source/test/example/c-api-kitchen-sink.c:256:43: warning: format specifies type 'int' but the argument has type 'BinaryenType' (aka 'unsigned long') [-Wformat]
  printf("  // BinaryenTypeI31ref: %d\n", i31ref);
                                   ~~     ^~~~~~
                                   %lu
/private/tmp/nix-build-binaryen-108.drv-0/source/test/example/c-api-kitchen-sink.c:262:44: warning: format specifies type 'int' but the argument has type 'BinaryenType' (aka 'unsigned long') [-Wformat]
  printf("  // BinaryenTypeDataref: %d\n", dataref);
                                    ~~     ^~~~~~~
                                    %lu
/private/tmp/nix-build-binaryen-108.drv-0/source/test/example/c-api-kitchen-sink.c:267:41: warning: format specifies type 'int' but the argument has type 'BinaryenType' (aka 'unsigned long') [-Wformat]
  printf("  // BinaryenTypeAuto: %d\n", BinaryenTypeAuto());
                                 ~~     ^~~~~~~~~~~~~~~~~~
                                 %lu
14 warnings generated.
   /private/tmp/nix-build-binaryen-108.drv-0/source/test/example/c-api-kitchen-sink.c /private/tmp/nix-build-binaryen-108.drv-0/source/test/example/c-api-kitchen-sink.c /private/tmp/nix-build-binaryen-108.drv-0/source/test/example/c-api-kitchen-sink.txt
link:  clang++ -std=c++17 example.o -L/private/tmp/nix-build-binaryen-108.drv-0/source/build/lib -lbinaryen -I/private/tmp/nix-build-binaryen-108.drv-0/source/t -g -pthread -o example -Wl,-rpath,/private/tmp/nix-build-binaryen-108.drv-0/source/build/lib
run... example
[wasm-validator error in function func] local.set's value type must be correct, on
(local.set $0
 (i64.const 1234)
)
build:  clang /private/tmp/nix-build-binaryen-108.drv-0/source/test/example/c-api-multiple-tables.c -c -o example.o -I/private/tmp/nix-build-binaryen-108.drv-0/source/src -g -L/private/tmp/nix-build-binaryen-108.drv-0/source/build/lib -pthread
clang-11: warning: argument unused during compilation: '-L/private/tmp/nix-build-binaryen-108.drv-0/source/build/lib' [-Wunused-command-line-argument]
   /private/tmp/nix-build-binaryen-108.drv-0/source/test/example/c-api-multiple-tables.c /private/tmp/nix-build-binaryen-108.drv-0/source/test/example/c-api-multiple-tables.c /private/tmp/nix-build-binaryen-108.drv-0/source/test/example/c-api-multiple-tables.txt
link:  clang++ -std=c++17 example.o -L/private/tmp/nix-build-binaryen-108.drv-0/source/build/lib -lbinaryen -I/private/tmp/nix-build-binaryen-108.drv-0/source/t -g -pthread -o example -Wl,-rpath,/private/tmp/nix-build-binaryen-108.drv-0/source/build/lib
run... example
build:  clang /private/tmp/nix-build-binaryen-108.drv-0/source/test/example/c-api-relooper-unreachable-if.cpp -c -o example.o -I/private/tmp/nix-build-binaryen-108.drv-0/source/src -g -L/private/tmp/nix-build-binaryen-108.drv-0/source/build/lib -pthread -std=c++17
clang-11: warning: argument unused during compilation: '-L/private/tmp/nix-build-binaryen-108.drv-0/source/build/lib' [-Wunused-command-line-argument]
/private/tmp/nix-build-binaryen-108.drv-0/source/test/example/c-api-relooper-unreachable-if.cpp:4:10: fatal error: 'cassert' file not found
#include <cassert>
         ^~~~~~~~~
1 error generated.
Traceback (most recent call last):
  File "/private/tmp/nix-build-binaryen-108.drv-0/source/build/../check.py", line 416, in <module>
    sys.exit(main())
  File "/private/tmp/nix-build-binaryen-108.drv-0/source/build/../check.py", line 399, in main
    TEST_SUITES[test]()
  File "/private/tmp/nix-build-binaryen-108.drv-0/source/build/../check.py", line 301, in run_example_tests
    subprocess.check_call(extra)
  File "/nix/store/lfayq1vz3szk4ji0s53v0x1ijcdn3qnx-python3-3.9.12/lib/python3.9/subprocess.py", line 373, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command '['clang', '/private/tmp/nix-build-binaryen-108.drv-0/source/test/example/c-api-relooper-unreachable-if.cpp', '-c', '-o', 'example.o', '-I/private/tmp/nix-build-binaryen-108.drv-0/source/src', '-g', '-L/private/tmp/nix-build-binaryen-108.drv-0/source/build/lib', '-pthread', '-std=c++17']' returned non-zero exit status 1.
error: builder for '/nix/store/s7irmilv2768w6dd9j6d7d04plrqdy60-binaryen-108.drv' failed with exit code 1;
       last 10 log lines:
       > Traceback (most recent call last):
       >   File "/private/tmp/nix-build-binaryen-108.drv-0/source/build/../check.py", line 416, in <module>
       >     sys.exit(main())
       >   File "/private/tmp/nix-build-binaryen-108.drv-0/source/build/../check.py", line 399, in main
       >     TEST_SUITES[test]()
       >   File "/private/tmp/nix-build-binaryen-108.drv-0/source/build/../check.py", line 301, in run_example_tests
       >     subprocess.check_call(extra)
       >   File "/nix/store/lfayq1vz3szk4ji0s53v0x1ijcdn3qnx-python3-3.9.12/lib/python3.9/subprocess.py", line 373, in check_call
       >     raise CalledProcessError(retcode, cmd)
       > subprocess.CalledProcessError: Command '['clang', '/private/tmp/nix-build-binaryen-108.drv-0/source/test/example/c-api-relooper-unreachable-if.cpp', '-c', '-o', 'example.o', '-I/private/tmp/nix-build-binaryen-108.drv-0/source/src', '-g', '-L/private/tmp/nix-build-binaryen-108.drv-0/source/build/lib', '-pthread', '-std=c++17']' returned non-zero exit status 1.
       For full logs, run 'nix log /nix/store/s7irmilv2768w6dd9j6d7d04plrqdy60-binaryen-108.drv'.
error: 1 dependencies of derivation '/nix/store/j6zgrvfff66rw6a2grkii7xzpjg1ni60-emscripten-3.1.12.drv' failed to build
error: build of '/nix/store/6hqrmkmdnbhgni36d7w219pf1958vknh-npm-8.11.0.drv', '/nix/store/j6zgrvfff66rw6a2grkii7xzpjg1ni60-emscripten-3.1.12.drv' failed
```
