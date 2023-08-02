From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnxruntime: 1.13.1 -> 1.15.1 and build on Darwin
Date: Wed, 02 Aug 2023 21:56:11 +0000
Message-ID: <226734.c1663028691@nixpkgs.nixlore.dev>
In-Reply-To: <226734@nixpkgs.nixlore.dev>
References: <226734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226734#issuecomment-1663028691
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see the following test failure on aarch64-linux:

```
onnxruntime-aarch64-linux> [----------] 15 tests from NhwcTransformerTests
onnxruntime-aarch64-linux> [ RUN      ] NhwcTransformerTests.Conv
onnxruntime-aarch64-linux> [       OK ] NhwcTransformerTests.Conv (17 ms)
onnxruntime-aarch64-linux> [ RUN      ] NhwcTransformerTests.ConvBlockBinary
onnxruntime-aarch64-linux> [       OK ] NhwcTransformerTests.ConvBlockBinary (14 ms)
onnxruntime-aarch64-linux> [ RUN      ] NhwcTransformerTests.ConvMaxPool
onnxruntime-aarch64-linux>     Which is: 0
onnxruntime-aarch64-linux> Google Test trace:
onnxruntime-aarch64-linux> /build/source/onnxruntime/test/common/tensor_op_test_utils.cc:14: ORT test random seed: 2345
onnxruntime-aarch64-linux> /build/source/onnxruntime/test/optimizer/nhwc_transformer_test.cc:560: Failure
onnxruntime-aarch64-linux> Expected equality of these values:
onnxruntime-aarch64-linux>   op_to_count["Transpose"]
onnxruntime-aarch64-linux>     Which is: 0
onnxruntime-aarch64-linux>   2
onnxruntime-aarch64-linux> Google Test trace:
onnxruntime-aarch64-linux> /build/source/onnxruntime/test/common/tensor_op_test_utils.cc:14: ORT test random seed: 2345
onnxruntime-aarch64-linux> /build/source/onnxruntime/test/optimizer/nhwc_transformer_test.cc:559: Failure
onnxruntime-aarch64-linux> Expected equality of these values:
onnxruntime-aarch64-linux>   op_to_count["com.microsoft.NhwcFusedConv"]
onnxruntime-aarch64-linux>     Which is: 0
onnxruntime-aarch64-linux>   1
onnxruntime-aarch64-linux> Google Test trace:
onnxruntime-aarch64-linux> /build/source/onnxruntime/test/common/tensor_op_test_utils.cc:14: ORT test random seed: 2345
onnxruntime-aarch64-linux> /build/source/onnxruntime/test/optimizer/nhwc_transformer_test.cc:560: Failure
onnxruntime-aarch64-linux> Expected equality of these values:
onnxruntime-aarch64-linux>   op_to_count["Transpose"]
onnxruntime-aarch64-linux>     Which is: 0
onnxruntime-aarch64-linux>   2
onnxruntime-aarch64-linux> Google Test trace:
onnxruntime-aarch64-linux> /build/source/onnxruntime/test/common/tensor_op_test_utils.cc:14: ORT test random seed: 2345
onnxruntime-aarch64-linux> /build/source/onnxruntime/test/optimizer/nhwc_transformer_test.cc:559: Failure
onnxruntime-aarch64-linux> Expected equality of these values:
onnxruntime-aarch64-linux>   op_to_count["com.microsoft.NhwcFusedConv"]
onnxruntime-aarch64-linux>     Which is: 0
onnxruntime-aarch64-linux>   1
onnxruntime-aarch64-linux> Google Test trace:
onnxruntime-aarch64-linux> /build/source/onnxruntime/test/common/tensor_op_test_utils.cc:14: ORT test random seed: 2345
onnxruntime-aarch64-linux> /build/source/onnxruntime/test/optimizer/nhwc_transformer_test.cc:560: Failure
onnxruntime-aarch64-linux> Expected equality of these values:
onnxruntime-aarch64-linux>   op_to_count["Transpose"]
onnxruntime-aarch64-linux>     Which is: 0
onnxruntime-aarch64-linux>   2
onnxruntime-aarch64-linux> Google Test trace:
onnxruntime-aarch64-linux> Expected equality of these values:
onnxruntime-aarch64-linux>   2
onnxruntime-aarch64-linux> Google Test trace:
onnxruntime-aarch64-linux> /build/source/onnxruntime/test/common/tensor_op_test_utils.cc:14: ORT test random seed: 2345
onnxruntime-aarch64-linux> /build/source/onnxruntime/test/optimizer/nhwc_transformer_test.cc:593: Failure
onnxruntime-aarch64-linux> Expected equality of these values:
onnxruntime-aarch64-linux>   op_to_count["com.microsoft.NhwcFusedConv"]
onnxruntime-aarch64-linux>     Which is: 0
onnxruntime-aarch64-linux>   1
onnxruntime-aarch64-linux> Google Test trace:
onnxruntime-aarch64-linux> /build/source/onnxruntime/test/common/tensor_op_test_utils.cc:14: ORT test random seed: 2345
onnxruntime-aarch64-linux> /build/source/onnxruntime/test/optimizer/nhwc_transformer_test.cc:594: Failure
onnxruntime-aarch64-linux> Expected equality of these values:
onnxruntime-aarch64-linux>   op_to_count["com.ms.internal.nhwc.MaxPool"]
onnxruntime-aarch64-linux>     Which is: 0
onnxruntime-aarch64-linux>   1
onnxruntime-aarch64-linux> Google Test trace:
onnxruntime-aarch64-linux> /build/source/onnxruntime/test/common/tensor_op_test_utils.cc:14: ORT test random seed: 2345
onnxruntime-aarch64-linux> /build/source/onnxruntime/test/optimizer/nhwc_transformer_test.cc:595: Failure
onnxruntime-aarch64-linux> Expected equality of these values:
onnxruntime-aarch64-linux>   op_to_count["Transpose"]
onnxruntime-aarch64-linux>     Which is: 0
onnxruntime-aarch64-linux>   2
onnxruntime-aarch64-linux> Google Test trace:
onnxruntime-aarch64-linux> /build/source/onnxruntime/test/common/tensor_op_test_utils.cc:14: ORT test random seed: 2345
onnxruntime-aarch64-linux> /build/source/onnxruntime/test/optimizer/nhwc_transformer_test.cc:593: Failure
onnxruntime-aarch64-linux> Expected equality of these values:
onnxruntime-aarch64-linux>   op_to_count["com.microsoft.NhwcFusedConv"]
onnxruntime-aarch64-linux>     Which is: 0
onnxruntime-aarch64-linux>   1
onnxruntime-aarch64-linux> Google Test trace:
onnxruntime-aarch64-linux> /build/source/onnxruntime/test/common/tensor_op_test_utils.cc:14: ORT test random seed: 2345
onnxruntime-aarch64-linux> /build/source/onnxruntime/test/optimizer/nhwc_transformer_test.cc:594: Failure
onnxruntime-aarch64-linux> Expected equality of these values:
onnxruntime-aarch64-linux>   op_to_count["com.ms.internal.nhwc.MaxPool"]
onnxruntime-aarch64-linux>     Which is: 0
onnxruntime-aarch64-linux>   1
onnxruntime-aarch64-linux>     Which is: 0
onnxruntime-aarch64-linux> /build/source/onnxruntime/test/optimizer/nhwc_transformer_test.cc:630: Failure
onnxruntime-aarch64-linux> Expected equality of these values:
onnxruntime-aarch64-linux>   op_to_count["com.microsoft.NhwcFusedConv"]
onnxruntime-aarch64-linux>     Which is: 0
onnxruntime-aarch64-linux>   2
onnxruntime-aarch64-linux> Google Test trace:
onnxruntime-aarch64-linux> /build/source/onnxruntime/test/common/tensor_op_test_utils.cc:14: ORT test random seed: 2345
onnxruntime-aarch64-linux> /build/source/onnxruntime/test/optimizer/nhwc_transformer_test.cc:631: Failure
onnxruntime-aarch64-linux> Expected equality of these values:
onnxruntime-aarch64-linux>   op_to_count["com.ms.internal.nhwc.GlobalAveragePool"]
onnxruntime-aarch64-linux>     Which is: 0
onnxruntime-aarch64-linux>   2
onnxruntime-aarch64-linux> Google Test trace:
onnxruntime-aarch64-linux> /build/source/onnxruntime/test/common/tensor_op_test_utils.cc:14: ORT test random seed: 2345
onnxruntime-aarch64-linux> /build/source/onnxruntime/test/optimizer/nhwc_transformer_test.cc:632: Failure
onnxruntime-aarch64-linux> Expected equality of these values:
onnxruntime-aarch64-linux>   op_to_count["Transpose"]
onnxruntime-aarch64-linux>     Which is: 0
onnxruntime-aarch64-linux>   2
onnxruntime-aarch64-linux> Google Test trace:
onnxruntime-aarch64-linux> /build/source/onnxruntime/test/common/tensor_op_test_utils.cc:14: ORT test random seed: 2345
onnxruntime-aarch64-linux> [  FAILED  ] NhwcTransformerTests.ConvGlobalAveragePoolFp16 (5 ms)
onnxruntime-aarch64-linux> [ RUN      ] NhwcTransformerTests.ConvAveragePoolFp16
onnxruntime-aarch64-linux> /build/source/onnxruntime/test/optimizer/nhwc_transformer_test.cc:667: Failure
onnxruntime-aarch64-linux> Expected equality of these values:
onnxruntime-aarch64-linux>   op_to_count["com.microsoft.NhwcFusedConv"]
onnxruntime-aarch64-linux>     Which is: 0
onnxruntime-aarch64-linux>   2
onnxruntime-aarch64-linux> Google Test trace:
onnxruntime-aarch64-linux> /build/source/onnxruntime/test/common/tensor_op_test_utils.cc:14: ORT test random seed: 2345
onnxruntime-aarch64-linux> /build/source/onnxruntime/test/optimizer/nhwc_transformer_test.cc:668: Failure
onnxruntime-aarch64-linux> Expected equality of these values:
onnxruntime-aarch64-linux>   op_to_count["com.ms.internal.nhwc.AveragePool"]
onnxruntime-aarch64-linux>     Which is: 0
onnxruntime-aarch64-linux>   2
onnxruntime-aarch64-linux> Google Test trace:
onnxruntime-aarch64-linux> [  FAILED  ] NhwcTransformerTests.ConvAveragePoolFp16 (5 ms)
onnxruntime-aarch64-linux> [----------] 15 tests from NhwcTransformerTests (675 ms total)
