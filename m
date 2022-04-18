From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.jaxlibWithCuda` build failure on x86_64-linux as of `891d0226`
Date: Mon, 18 Apr 2022 17:47:56 +0000
Message-ID: <169148.c1101602779@nixpkgs.nixlore.dev>
In-Reply-To: <169148@nixpkgs.nixlore.dev>
References: <169148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169148#issuecomment-1101602779
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as the error message goes it seems like it wants LLVM clang rather than GNU g++.

```
       > ERROR: /build/output/external/org_tensorflow/tensorflow/core/framework/BUILD:1400:31 Middleman _middlemen/@org_Utensorflow_S_Stensorflow_Score_Sframework_Cattr_Uvalue_Uproto_Utext-BazelCppSemantics_build_arch_k8-opt failed: (Exit 1): crosstool_wrapper_driver_is_not_gcc failed: error executing command external/local_config_cuda/crosstool/clang/bin/crosstool_wrapper_driver_is_not_gcc @bazel-out/k8-opt/bin/external/org_tensorflow/tensorflow/tools/proto_text/gen_proto_text_functions-2.params
```
