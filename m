From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow-lite: 2.5.0 -> 2.13.0, switch build to bazel
Date: Fri, 07 Jul 2023 14:06:02 +0000
Message-ID: <240333.c1625468864@nixpkgs.nixlore.dev>
In-Reply-To: <240333@nixpkgs.nixlore.dev>
References: <240333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240333#issuecomment-1625468864
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `sha256` we get from Bazil fetching all the dependencies might be different for various platforms as it is the case for the regular Tensorflow package. This should be verified an implemented similarly if necessary. I don't have easy access to hardware other than `x86_64-linux`.

This is solved with https://github.com/NixOS/nixpkgs/pull/240333/commits/d824057508c9383df6ea13aee7713aebdbbd5c06.
It should be possible to also support macOS, but it would require computing the correct dependency hash and I don't have the hardware for that.

## About cross-compilation

The code is a bit more complicated to support cross-compilation with the ARM-toolchain that is built into the Bazel project, but unfortunately `nix build .#legacyPackages.x86_64-linux.pkgsCross.aarch64-multiplatform.tensorflow-lite` does not work because the cross-compiler binary is missing during the build.
```
[161 / 383] Compiling src/idl_parser.cpp [for host]; 30s local ... (8 actions, 7 running)
[166 / 383] Compiling src/idl_parser.cpp [for host]; 39s local ... (8 actions, 7 running)
[171 / 383] Compiling src/idl_parser.cpp [for host]; 47s local ... (8 actions, 7 running)
[174 / 383] Compiling src/idl_parser.cpp [for host]; 58s local ... (8 actions running)
ERROR: /build/output/external/XNNPACK/BUILD.bazel:4660:19: Compiling src/enums/microkernel-type.c failed: (Exit 1): aarch64-none-linux-gnu-gcc failed>
src/main/tools/process-wrapper-legacy.cc:80: "execvp(/build/output/external/aarch64_linux_toolchain/bin/aarch64-none-linux-gnu-gcc, ...)": No such fi>
ERROR: /build/output/external/ruy/ruy/BUILD:730:11: Compiling ruy/kernel_avx.cc failed: (Exit 1): aarch64-none-linux-gnu-gcc failed: error executing >
src/main/tools/process-wrapper-legacy.cc:80: "execvp(/build/output/external/aarch64_linux_toolchain/bin/aarch64-none-linux-gnu-gcc, ...)": No such fi>
ERROR: /build/output/external/XNNPACK/BUILD.bazel:4660:19: Compiling src/enums/node-type.c failed: (Exit 1): aarch64-none-linux-gnu-gcc failed: error>
src/main/tools/process-wrapper-legacy.cc:80: "execvp(/build/output/external/aarch64_linux_toolchain/bin/aarch64-none-linux-gnu-gcc, ...)": No such fi>
INFO: Elapsed time: 82.720s, Critical Path: 59.70s
INFO: 423 processes: 392 internal, 31 local.
FAILED: Build did NOT complete successfully
FAILED: Build did NOT complete successfully
```
I think that matching up Bazel's `elinux_aarch64` with `x86_64-linux` is correct. I'm not sure what `elinux_armhf` should be matched with, so I skipped that one.

I think cross compiling for `gnu64` is also something that should work, but that's not working either since `nix build  .#legacyPackages.x86_64-linux.pkgsCross.gnu64.tensorflow-lite` fails with:
```
ERROR: /build/output/external/flatbuffers/src/BUILD.bazel:53:11: Compiling src/idl_gen_csharp.cpp failed: (Exit 1): x86_64-unknown-linux-gnu-gcc fail>
external/flatbuffers/src/idl_gen_csharp.cpp:19:10: fatal error: unordered_set: No such file or directory
   19 | #include <unordered_set>
      |          ^~~~~~~~~~~~~~~
compilation terminated.
ERROR: /build/output/external/flatbuffers/grpc/src/compiler/BUILD.bazel:107:11: Compiling grpc/src/compiler/ts_generator.cc failed: (Exit 1): x86_64->
external/flatbuffers/grpc/src/compiler/ts_generator.cc:24:10: fatal error: map: No such file or directory
   24 | #include <map>
      |          ^~~~~
compilation terminated.
ERROR: /build/output/external/flatbuffers/src/BUILD.bazel:53:11: Compiling src/idl_gen_dart.cpp failed: (Exit 1): x86_64-unknown-linux-gnu-gcc failed>
external/flatbuffers/src/idl_gen_dart.cpp:18:10: fatal error: cassert: No such file or directory
   18 | #include <cassert>
      |          ^~~~~~~~~
compilation terminated.
ERROR: /build/output/external/flatbuffers/src/BUILD.bazel:53:11: Compiling src/flatc_main.cpp failed: (Exit 1): x86_64-unknown-linux-gnu-gcc failed: >
external/flatbuffers/src/flatc_main.cpp:17:10: fatal error: cstdio: No such file or directory
   17 | #include <cstdio>
      |          ^~~~~~~~
compilation terminated.
ERROR: /build/output/external/flatbuffers/src/BUILD.bazel:9:11: Compiling src/idl_parser.cpp failed: (Exit 1): x86_64-unknown-linux-gnu-gcc failed: e>
external/flatbuffers/src/idl_parser.cpp:17:10: fatal error: algorithm: No such file or directory
   17 | #include <algorithm>
      |          ^~~~~~~~~~~
compilation terminated.
INFO: Elapsed time: 14.562s, Critical Path: 0.20s
INFO: 106 processes: 106 internal.
FAILED: Build did NOT complete successfully
FAILED: Build did NOT complete successfully
```
Doe anyone now how to do this properly?
Otherwise I should probably just remove that extra code for cross compilation.
