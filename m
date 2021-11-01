From: "cocreature" <cocreature@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel_4 fails to build on aarch64-darwin
Date: Mon, 01 Nov 2021 21:09:28 +0000
Message-ID: <134758.c956593041@nixpkgs.nixlore.dev>
In-Reply-To: <134758@nixpkgs.nixlore.dev>
References: <134758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134758#issuecomment-956593041
X-GitHub-Login: cocreature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I seem to be getting a different error
```
FAIL: //examples/cpp:hello-success_test (see /private/tmp/nix-build-bazel-4.2.1.drv-0/_bazel_builder/be75a0ea28bc829c1f56b23f6947b302/execroot/io_bazel/bazel-out/darwin_arm64-fastbuild/testlogs/examples/cpp/hello-success_test/test.log)
[19 / 25] 2 actions running
    @bazel_tools//tools/jdk:platformclasspath; 0s processwrapper-sandbox
    Testing //examples/cpp:hello-success_test; 0s processwrapper-sandbox
INFO: From Testing //examples/cpp:hello-success_test:
[19 / 25] 1 / 2 tests, 1 failed; 2 actions running; last test: ...success_test
    @bazel_tools//tools/jdk:platformclasspath; 0s processwrapper-sandbox
    Testing //examples/cpp:hello-success_test; 0s processwrapper-sandbox
==================== Test output for //examples/cpp:hello-success_test:
================================================================================
[19 / 25] 1 / 2 tests, 1 failed; 2 actions running; last test: ...success_test
    @bazel_tools//tools/jdk:platformclasspath; 0s processwrapper-sandbox
    Testing //examples/cpp:hello-success_test; 0s processwrapper-sandbox
[21 / 25] 1 / 2 tests, 1 failed;  1 action; last test: ...p:hello-success_test
    @bazel_tools//tools/jdk:platformclasspath; 0s processwrapper-sandbox
[22 / 25] 1 / 2 tests, 1 failed; 2 actions, 0 running; last test: ...cess_test
    [Prepa] Building .../example/myproject/libhello-lib.jar (1 source file)
    [Prepa] .../java-native/src/main/java/com/example/myproject:hello-lib
[23 / 25] 1 / 2 tests, 1 failed; 2 actions, 1 running; last test: ...cess_test
    .../src/main/java/com/example/myproject:hello-lib; 0s multiplex-worker
    [Prepa] Building .../java/com/example/myproject/hello.jar (1 source file)
[23 / 25] 1 / 2 tests, 1 failed; 2 actions running; last test: ...success_test
    .../src/main/java/com/example/myproject:hello-lib; 0s multiplex-worker
    Building .../myproject/hello.jar (1 source file); 0s multiplex-worker
[25 / 26] 1 / 2 tests, 1 failed;  1 action; last test: ...p:hello-success_test
    [Prepa] Testing //.../src/test/java/com/example/myproject:hello
[25 / 26] 1 / 2 tests, 1 failed;  1 action; last test: ...p:hello-success_test
    Testing //.../java/com/example/myproject:hello; 0s processwrapper-sandbox
INFO: Elapsed time: 9.754s, Critical Path: 2.62s
[26 / 26] 2 / 2 tests, 1 failed; checking cached actions; last test: ...:hello
INFO: 26 processes: 11 internal, 13 processwrapper-sandbox, 2 worker.
[26 / 26] 2 / 2 tests, 1 failed; checking cached actions; last test: ...:hello
INFO: Build completed, 1 test FAILED, 26 total actions
//examples/java-native/src/test/java/com/example/myproject:hello         PASSED in 0.3s
//examples/cpp:hello-success_test                                        FAILED in 0.1s
  /private/tmp/nix-build-bazel-4.2.1.drv-0/_bazel_builder/be75a0ea28bc829c1f56b23f6947b302/execroot/io_bazel/bazel-out/darwin_arm64-fastbuild/testlogs/examples/cpp/hello-success_test/test.log
```
so it looks like everything built fine but then it fails to run the install tests. The log just seems empty so no idea what is failing.

`doInstallCheck` gets me a bit further. Not yet at the point where I can say how usable it is.
