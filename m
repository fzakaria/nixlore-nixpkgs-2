From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: add CUDA support
Date: Wed, 25 Oct 2023 05:26:48 +0000
Message-ID: <260745.rc1371170889@nixpkgs.nixlore.dev>
In-Reply-To: <260745.rc1370902791@nixpkgs.nixlore.dev>
References: <260745@nixpkgs.nixlore.dev> <260745.rc1370902791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260745#discussion_r1371170889
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -74,9 +81,43 @@ let
> [...]
> +  ];
> +
> +  cuda-native-redist = symlinkJoin {
> +    name = "cuda-native-redist-${cudaVersion}";
> +    paths = with cudaPackages; [
> +      cuda_cudart # cuda_runtime.h cuda_runtime_api.h
> +      cuda_nvcc
> +    ] ++ cuda-common-redist;

By default, onnxruntime will static link CUDA runtime, which results in a big size around 265Mb, and could run without `cuda_cudart`.

I had tried to simply add `-DBUILD_SHARED_LIBS=ON`, and results in errors below, no further in-depth study.
```
onnxruntime> /nix/store/74y3751gsixaz9797ib0hp7c658sp1y5-binutils-2.40/bin/ld: /tmp/nix-build-onnxruntime-1.15.1.drv-11/cctk5oN3.ltrans54.ltrans.o: in function `onnxruntime::TfIdfVectorizer::TfIdfVectorizer(onnxruntime::OpKernelInfo const&)':
onnxruntime> <artificial>:(.text._ZN11onnxruntime15TfIdfVectorizerC2ERKNS_12OpKernelInfoE+0x94c): undefined reference to `onnx::AttributeProto_AttributeType_Name[abi:cxx11](onnx::AttributeProto_AttributeType)'
onnxruntime> /nix/store/74y3751gsixaz9797ib0hp7c658sp1y5-binutils-2.40/bin/ld: <artificial>:(.text._ZN11onnxruntime15TfIdfVectorizerC2ERKNS_12OpKernelInfoE+0x95b): undefined reference to `onnx::AttributeProto_AttributeType_Name[abi:cxx11](onnx::AttributeProto_AttributeType)'
onnxruntime> /nix/store/74y3751gsixaz9797ib0hp7c658sp1y5-binutils-2.40/bin/ld: <artificial>:(.text._ZN11onnxruntime15TfIdfVectorizerC2ERKNS_12OpKernelInfoE+0xb0c): undefined reference to `onnx::AttributeProto_AttributeType_Name[abi:cxx11](onnx::AttributeProto_AttributeType)'
onnxruntime> /nix/store/74y3751gsixaz9797ib0hp7c658sp1y5-binutils-2.40/bin/ld: <artificial>:(.text._ZN11onnxruntime15TfIdfVectorizerC2ERKNS_12OpKernelInfoE+0xb1b): undefined reference to `onnx::AttributeProto_AttributeType_Name[abi:cxx11](onnx::AttributeProto_AttributeType)'
onnxruntime> /nix/store/74y3751gsixaz9797ib0hp7c658sp1y5-binutils-2.40/bin/ld: /tmp/nix-build-onnxruntime-1.15.1.drv-11/cctk5oN3.ltrans99.ltrans.o: in function `onnxruntime::common::Status onnxruntime::OpNodeProtoHelper<onnxruntime::ProtoHelperNodeContext>::GetAttrsAsSpan<long>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, gsl::span<long const, 18446744073709551615ul>&) const':
onnxruntime> <artificial>:(.text._ZNK11onnxruntime17OpNodeProtoHelperINS_22ProtoHelperNodeContextEE14GetAttrsAsSpanIlEENS_6common6StatusERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEERN3gsl4spanIKT_Lm18446744073709551615EEE+0xac): undefined reference to `onnx::AttributeProto_AttributeType_Name[abi:cxx11](onnx::AttributeProto_AttributeType)'
onnxruntime> /nix/store/74y3751gsixaz9797ib0hp7c658sp1y5-binutils-2.40/bin/ld: /tmp/nix-build-onnxruntime-1.15.1.drv-11/cctk5oN3.ltrans99.ltrans.o:<artificial>:(.text._ZNK11onnxruntime17OpNodeProtoHelperINS_22ProtoHelperNodeContextEE14GetAttrsAsSpanIlEENS_6common6StatusERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEERN3gsl4spanIKT_Lm18446744073709551615EEE+0xc8): more undefined references to `onnx::AttributeProto_AttributeType_Name[abi:cxx11](onnx::AttributeProto_AttributeType)' follow
onnxruntime> collect2: error: ld returned 1 exit status
onnxruntime> make[2]: *** [CMakeFiles/onnxruntime.dir/build.make:160: libonnxruntime.so.1.15.1] Error 1
onnxruntime> make[1]: *** [CMakeFiles/Makefile2:1261: CMakeFiles/onnxruntime.dir/all] Error 2
```
