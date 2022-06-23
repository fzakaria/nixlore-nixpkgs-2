From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] emscripten: 3.1.10 -> 3.1.14
Date: Thu, 23 Jun 2022 14:38:28 +0000
Message-ID: <178620.c1164492657@nixpkgs.nixlore.dev>
In-Reply-To: <178620@nixpkgs.nixlore.dev>
References: <178620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178620#issuecomment-1164492657
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On x86_darwin, `binaryen` fails with:
```
clang-11: warning: argument unused during compilation: '-L/private/tmp/nix-build-binaryen-109.drv-0/source/build/lib' [-Wunused-command-line-argument]
/private/tmp/nix-build-binaryen-109.drv-0/source/test/example/c-api-relooper-unreachable-if.cpp:4:10: fatal error: 'cassert' file not found
#include <cassert>
         ^~~~~~~~~
1 error generated.
Traceback (most recent call last):
  File "/private/tmp/nix-build-binaryen-109.drv-0/source/build/../check.py", line 416, in <module>
    sys.exit(main())
  File "/private/tmp/nix-build-binaryen-109.drv-0/source/build/../check.py", line 399, in main
    TEST_SUITES[test]()
  File "/private/tmp/nix-build-binaryen-109.drv-0/source/build/../check.py", line 301, in run_example_tests
    subprocess.check_call(extra)
  File "/nix/store/s3xwz0p7ng23dn2ixhksrdgs3gmq8fbg-python3-3.10.4/lib/python3.10/subprocess.py", line 369, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command '['clang', '/private/tmp/nix-build-binaryen-109.drv-0/source/test/example/c-api-relooper-unreachable-if.cpp', '-c', '-o', 'example.o', '-I/private/tmp/nix-build-binaryen-109.drv-0/source/src', '-g', '-L/private/tmp/nix-build-binaryen-109.drv-0/source/build/lib', '-pthread', '-std=c++17']' returned non-zero exit status 1.
error: builder for '/nix/store/b8lb75mmf4vxdrk8718bxpvy10x84wna-binaryen-109.drv' failed with exit code 1;
       last 10 log lines:
       > Traceback (most recent call last):
       >   File "/private/tmp/nix-build-binaryen-109.drv-0/source/build/../check.py", line 416, in <module>
       >     sys.exit(main())
       >   File "/private/tmp/nix-build-binaryen-109.drv-0/source/build/../check.py", line 399, in main
       >     TEST_SUITES[test]()
       >   File "/private/tmp/nix-build-binaryen-109.drv-0/source/build/../check.py", line 301, in run_example_tests
       >     subprocess.check_call(extra)
       >   File "/nix/store/s3xwz0p7ng23dn2ixhksrdgs3gmq8fbg-python3-3.10.4/lib/python3.10/subprocess.py", line 369, in check_call
       >     raise CalledProcessError(retcode, cmd)
       > subprocess.CalledProcessError: Command '['clang', '/private/tmp/nix-build-binaryen-109.drv-0/source/test/example/c-api-relooper-unreachable-if.cpp', '-c', '-o', 'example.o', '-I/private/tmp/nix-build-binaryen-109.drv-0/source/src', '-g', '-L/private/tmp/nix-build-binaryen-109.drv-0/source/build/lib', '-pthread', '-std=c++17']' returned non-zero exit status 1.
       For full logs, run 'nix log /nix/store/b8lb75mmf4vxdrk8718bxpvy10x84wna-binaryen-109.drv'.
```
