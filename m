From: "petersjt014" <petersjt014@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tlsh output does not include the binary
Date: Thu, 17 Dec 2020 03:30:53 +0000
Message-ID: <106332.c747181809@nixpkgs.nixlore.dev>
In-Reply-To: <106332@nixpkgs.nixlore.dev>
References: <106332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106332#issuecomment-747181809
X-GitHub-Login: petersjt014
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried [adding a buildPhase](https://github.com/petersjt014/nixpkgs/blob/master/pkgs/development/python-modules/tlsh/default.nix) manually. Here's the tail end of the build log:

````
Scanning dependencies of target simple_unittest
[ 68%] Building CXX object test/CMakeFiles/simple_unittest.dir/simple_unittest.cpp.o
[ 75%] Linking CXX executable ../../../bin/simple_unittest
[ 75%] Built target simple_unittest
Scanning dependencies of target tlsh_unittest
[ 81%] Building CXX object test/CMakeFiles/tlsh_unittest.dir/tlsh_unittest.cpp.o
[ 87%] Linking CXX executable ../../../bin/tlsh_unittest
[ 87%] Built target tlsh_unittest
Scanning dependencies of target rand_tags
[ 93%] Building CXX object utils/CMakeFiles/rand_tags.dir/rand_tags.cpp.o
[100%] Linking CXX executable ../../../bin/rand_tags
[100%] Built target rand_tags
/build/source/build/release
Running tests...
Test project /build/source/build/release
    Start 1: tlsh_unittest_len
Process not started
 /build/source/Testing/test.sh
[no such file or directory]
1/2 Test #1: tlsh_unittest_len ................***Not Run   0.00 sec
    Start 2: tlsh_unittest_xlen
Process not started
 /build/source/Testing/test.sh
[no such file or directory]
2/2 Test #2: tlsh_unittest_xlen ...............***Not Run   0.00 sec

0% tests passed, 2 tests failed out of 2

Total Test time (real) =   0.01 sec

The following tests FAILED:
          1 - tlsh_unittest_len (BAD_COMMAND)
          2 - tlsh_unittest_xlen (BAD_COMMAND)
Errors while running CTest
make: *** [Makefile:81: test] Error 8
builder for '/nix/store/a3mvqlrgja9xli179hy6li7k0917hjbs-python2.7-tlsh-3.4.5.drv' failed with exit code 2
error: build of '/nix/store/a3mvqlrgja9xli179hy6li7k0917hjbs-python2.7-tlsh-3.4.5.drv' failed
````

I'm not sure how to deal with those two tests.
