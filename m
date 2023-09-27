From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: 2.11.1 -> 2.13.0
Date: Wed, 27 Sep 2023 10:15:38 +0000
Message-ID: <255998.c1737112734@nixpkgs.nixlore.dev>
In-Reply-To: <255998@nixpkgs.nixlore.dev>
References: <255998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255998#issuecomment-1737112734
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I cannot build `python310Packages.tensorflowWithCuda` with the latest changes. `python310Packages.tensorflow` now works fine though.
> 
> ```
> [6,452 / 7,187] Compiling tensorflow/core/ops/nn_ops.cc [for host]; 8s local ... (12 actions, 11 running)
> ERROR: /build/source/tensorflow/compiler/xla/stream_executor/cuda/BUILD:377:11: Compiling tensorflow/compiler/xla/stream_executor/cuda/cuda_dnn.cc failed: (Exit 1): crosstool_wrapper_driver_is_not_gcc failed: error executing command external/local_config_cuda/crosstool/clang/bin/crosstool_wrapper_driver_is_not_gcc -MD -MF bazel-out/k8-opt/bin/tensorflow/compiler/xla/stream_executor/cuda/_objs/cudnn_plugin/cuda_dnn.pic.d ... (remaining 133 arguments skipped)
> In file included from bazel-out/k8-opt/bin/external/cudnn_frontend_archive/_virtual_includes/cudnn_frontend/third_party/cudnn_frontend/include/cudnn_frontend_Operation.h:37,
>                  from bazel-out/k8-opt/bin/external/cudnn_frontend_archive/_virtual_includes/cudnn_frontend/third_party/cudnn_frontend/include/cudnn_frontend_OperationGraph.h:36,
>                  from bazel-out/k8-opt/bin/external/cudnn_frontend_archive/_virtual_includes/cudnn_frontend/third_party/cudnn_frontend/include/cudnn_frontend_Heuristics.h:31,
>                  from bazel-out/k8-opt/bin/external/cudnn_frontend_archive/_virtual_includes/cudnn_frontend/third_party/cudnn_frontend/include/cudnn_frontend.h:101,
>                  from tensorflow/compiler/xla/stream_executor/cuda/cuda_dnn.cc:56:
> bazel-out/k8-opt/bin/external/cudnn_frontend_archive/_virtual_includes/cudnn_frontend/third_party/cudnn_frontend/include/cudnn_frontend_PointWiseDesc.h: In member function 'int64_t cudnn_frontend::PointWiseDesc_v8::getPortCount() const':
> bazel-out/k8-opt/bin/external/cudnn_frontend_archive/_virtual_includes/cudnn_frontend/third_party/cudnn_frontend/include/cudnn_frontend_PointWiseDesc.h:69:16: error: enumeration value 'CUDNN_POINTWISE_RECIPROCAL' not handled in switch [-Werror=switch]
>    69 |         switch (mode) {
>       |                ^
> In file included from bazel-out/k8-opt/bin/external/cudnn_frontend_archive/_virtual_includes/cudnn_frontend/third_party/cudnn_frontend/include/cudnn_frontend_OperationGraph.h:36,
>                  from bazel-out/k8-opt/bin/external/cudnn_frontend_archive/_virtual_includes/cudnn_frontend/third_party/cudnn_frontend/include/cudnn_frontend_Heuristics.h:31,
>                  from bazel-out/k8-opt/bin/external/cudnn_frontend_archive/_virtual_includes/cudnn_frontend/third_party/cudnn_frontend/include/cudnn_frontend.h:101,
>                  from tensorflow/compiler/xla/stream_executor/cuda/cuda_dnn.cc:56:
> bazel-out/k8-opt/bin/external/cudnn_frontend_archive/_virtual_includes/cudnn_frontend/third_party/cudnn_frontend/include/cudnn_frontend_Operation.h: In member function 'cudnn_frontend::Operation_v8&& cudnn_frontend::OperationBuilder_v8::build_pointwise_op()':
> bazel-out/k8-opt/bin/external/cudnn_frontend_archive/_virtual_includes/cudnn_frontend/third_party/cudnn_frontend/include/cudnn_frontend_Operation.h:413:16: error: enumeration value 'CUDNN_POINTWISE_RECIPROCAL' not handled in switch [-Werror=switch]
>   413 |         switch (m_operation.pointwise_mode) {
>       |                ^
> cc1plus: some warnings being treated as errors
> INFO: Elapsed time: 656.374s, Critical Path: 70.98s
> INFO: 10193 processes: 6353 internal, 3840 local.
> FAILED: Build did NOT complete successfully
> FAILED: Build did NOT complete successfully
> ```

Might be related to this (https://github.com/tensorflow/tensorflow/issues/60398) upstream issue considering that `nixpkgs` CUDA currently defaults to cuDNN 8.9. I'll try (no CUDA setup here) to investigate this further.
