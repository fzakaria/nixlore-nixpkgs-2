From: "acairncross" <acairncross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.onnx: use github source & enable many more tests
Date: Mon, 13 Feb 2023 21:38:20 +0000
Message-ID: <214990.c1428724825@nixpkgs.nixlore.dev>
In-Reply-To: <214990@nixpkgs.nixlore.dev>
References: <214990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214990#issuecomment-1428724825
X-GitHub-Login: acairncross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, using `--pure` (well I tried both, and they're behaving the same).

I tried dumping the failing linker command, which is the same both in nix-shell and nix-build:

```
/nix/store/1y8i61anhs9hh1g5x3zw2fvdbivwixzg-gcc-wrapper-11.3.0/bin/g++ -Wnon-virtual-dtor -O3 -DNDEBUG -rdynamic CMakeFiles/onnx_gtests.dir/onnx/test/cpp/common_path_test.cc.o CMakeFiles/onnx_gtests.dir/onnx/test/cpp/data_propagation_test.cc.o CMakeFiles/onnx_gtests.dir/onnx/test/cpp/function_context_test.cc.o CMakeFiles/onnx_gtests.dir/onnx/test/cpp/function_get_test.cc.o CMakeFiles/onnx_gtests.dir/onnx/test/cpp/function_verify_test.cc.o CMakeFiles/onnx_gtests.dir/onnx/test/cpp/op_reg_test.cc.o CMakeFiles/onnx_gtests.dir/onnx/test/cpp/parser_test.cc.o CMakeFiles/onnx_gtests.dir/onnx/test/cpp/schema_registration_test.cc.o CMakeFiles/onnx_gtests.dir/onnx/test/cpp/shape_inference_test.cc.o CMakeFiles/onnx_gtests.dir/onnx/test/cpp/test_main.cc.o -o onnx_gtests -Wl,-rpath,/nix/store/qnnpqln7cx726mfnx8348yil8jbk4l2k-protobuf-3.21.12/lib /nix/store/yf6npmg5mj2yg17cs82szb4glbg3skm5-gtest-1.12.1/lib/libgtest.a libonnx.a libonnx_proto.a /nix/store/qnnpqln7cx726mfnx8348yil8jbk4l2k-protobuf-3.21.12/lib/libprotobuf.so /nix/store/qnnpqln7cx726mfnx8348yil8jbk4l2k-protobuf-3.21.12/lib/libprotobuf.so
```

I also tried dumping the environment variables in nix-shell and nix-build, and there are obviously some differences but they don't look obviously impactful.
