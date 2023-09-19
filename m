From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easyocr: 1.7.0 -> 1.7.1
Date: Tue, 19 Sep 2023 08:39:30 +0000
Message-ID: <255883.c1725069979@nixpkgs.nixlore.dev>
In-Reply-To: <255883@nixpkgs.nixlore.dev>
References: <255883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255883#issuecomment-1725069979
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package fails to build due to a collision between two versions of `python3Packages.protobuf`:
- `onnx` brings `python3.10-protobuf-3.20.3`
- `torch` brings `python3.10-protobuf-4.24.2`

The logical thing to do would be to build `onnx` with protobuf 4, but this doesn't work:
```
[ 11%] Building CXX object CMakeFiles/onnx_proto.dir/onnx/onnx-data.pb.cc.o
In file included from /nix/store/6g95lmz80xfif95p86lbpwddas480kdh-protobuf-3.24.2/include/google/protobuf/io/coded_stream.h:130,
                 from /build/source/.setuptools-cmake-build/onnx/onnx-operators-ml.pb.h:24,
                 from /build/source/.setuptools-cmake-build/onnx/onnx-operators-ml.pb.cc:4:
/nix/store/6g95lmz80xfif95p86lbpwddas480kdh-protobuf-3.24.2/include/google/protobuf/stubs/common.h:44:10: fatal error: absl/strings/string_view.h: No such file or directory
   44 | #include "absl/strings/string_view.h"
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
In file included from /nix/store/6g95lmz80xfif95p86lbpwddas480kdh-protobuf-3.24.2/include/google/protobuf/io/coded_stream.h:130,
                 from /build/source/.setuptools-cmake-build/onnx/onnx-ml.pb.h:24,
                 from /build/source/.setuptools-cmake-build/onnx/onnx-ml.pb.cc:4:
/nix/store/6g95lmz80xfif95p86lbpwddas480kdh-protobuf-3.24.2/include/google/protobuf/stubs/common.h:44:10: fatal error: absl/strings/string_view.h: No such file or directory
   44 | #include "absl/strings/string_view.h"
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
In file included from /nix/store/6g95lmz80xfif95p86lbpwddas480kdh-protobuf-3.24.2/include/google/protobuf/io/coded_stream.h:130,
                 from /build/source/.setuptools-cmake-build/onnx/onnx-data.pb.h:24,
                 from /build/source/.setuptools-cmake-build/onnx/onnx-data.pb.cc:4:
/nix/store/6g95lmz80xfif95p86lbpwddas480kdh-protobuf-3.24.2/include/google/protobuf/stubs/common.h:44:10: fatal error: absl/strings/string_view.h: No such file or directory
   44 | #include "absl/strings/string_view.h"
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/onnx_proto.dir/build.make:109: CMakeFiles/onnx_proto.dir/onnx/onnx-ml.pb.cc.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/onnx_proto.dir/build.make:123: CMakeFiles/onnx_proto.dir/onnx/onnx-operators-ml.pb.cc.o] Error 1
make[2]: *** [CMakeFiles/onnx_proto.dir/build.make:137: CMakeFiles/onnx_proto.dir/onnx/onnx-data.pb.cc.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:172: CMakeFiles/onnx_proto.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
```

I am open for help/suggestions on this.
