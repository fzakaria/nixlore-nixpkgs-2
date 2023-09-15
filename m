From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.onnx: switch to protobuf 4.x
Date: Fri, 15 Sep 2023 10:16:03 +0000
Message-ID: <255077.c1721029269@nixpkgs.nixlore.dev>
In-Reply-To: <255077@nixpkgs.nixlore.dev>
References: <255077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255077#issuecomment-1721029269
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

alright, the failure I get on linux it seems is
```
.cc.o
onnx> [ 97%] Building CXX object CMakeFiles/onnx_gtests.dir/onnx/test/cpp/test_main.cc.o
onnx> [ 98%] Linking CXX executable onnx_gtests
onnx> /nix/store/rhhll3vwpj38ri72ahrrrvcbkhz4fhh6-binutils-2.40/bin/ld: CMakeFiles/onnx_
gtests.dir/onnx/test/cpp/data_propagation_test.cc.o: in function `onnx::Test::DataPropag
ationImplTest_SymbolicShapeTest_Test::TestBody()':
onnx> data_propagation_test.cc:(.text+0x310f): undefined reference to `google::protobuf:
:internal::ArenaStringPtr::Set(absl::lts_20230125::string_view, google::protobuf::Arena*
)'
onnx> /nix/store/rhhll3vwpj38ri72ahrrrvcbkhz4fhh6-binutils-2.40/bin/ld: CMakeFiles/onnx_
gtests.dir/onnx/test/cpp/function_context_test.cc.o: in function `onnx::Test::FunctionAP
ITest_ContextDependentFunctionTest_Test::TestBody()':
onnx> function_context_test.cc:(.text+0x36fb): undefined reference to `google::protobuf:
:internal::ArenaStringPtr::Set(absl::lts_20230125::string_view, google::protobuf::Arena*
)'
onnx> /nix/store/rhhll3vwpj38ri72ahrrrvcbkhz4fhh6-binutils-2.40/bin/ld: CMakeFiles/onnx_
gtests.dir/onnx/test/cpp/function_context_test.cc.o: in function `onnx::Test::FunctionAP
ITest_TypeContextTest_Test::TestBody()':
onnx> function_context_test.cc:(.text+0x48bc): undefined reference to `google::protobuf:
:internal::ArenaStringPtr::Set(absl::lts_20230125::string_view, google::protobuf::Arena*
)'
onnx> /nix/store/rhhll3vwpj38ri72ahrrrvcbkhz4fhh6-binutils-2.40/bin/ld: CMakeFiles/onnx_
onnx> function_verify_test.cc:(.text+0x4e26): undefined reference to `google::protobuf::'
onnx> /nix/store/rhhll3vwpj38ri72ahrrrvcbkhz4fhh6-binutils-2.40/bin/ld: CMakeFiles/onnx_gtests.dir/onnx/test/cpp/function_verify_test.cc.o: in function `onnx::Test::RegisterFunctionSchema()':
onnx> function_verify_test.cc:(.text+0x5f42): undefined reference to `google::protobuf::internal::ArenaStringPtr::Set(absl::lts_20230125::string_view, google::protobuf::Arena*)'
onnx> /nix/store/rhhll3vwpj38ri72ahrrrvcbkhz4fhh6-binutils-2.40/bin/ld: CMakeFiles/onnx_gtests.dir/onnx/test/cpp/function_verify_test.cc.o:function_verify_test.cc:(.text+0x5f7f): more undefined references to `google::protobuf::internal::ArenaStringPtr::Set(absl::lts_20230125::string_view, google::protobuf::Arena*)' follow
onnx> collect2: error: ld returned 1 exit status
onnx> make[2]: *** [CMakeFiles/onnx_gtests.dir/build.make:246: onnx_gtests] Error 1
onnx> make[1]: *** [CMakeFiles/Makefile2:252: CMakeFiles/onnx_gtests.dir/all] Error 2
onnx> make[1]: *** Waiting for unfinished jobs....
```
