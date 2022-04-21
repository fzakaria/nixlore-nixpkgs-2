From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_magma:_2.5.4_=E2=86=92_2.6.2?=
Date: Thu, 21 Apr 2022 03:59:30 +0000
Message-ID: <169520.c1104682533@nixpkgs.nixlore.dev>
In-Reply-To: <169520@nixpkgs.nixlore.dev>
References: <169520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169520#issuecomment-1104682533
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this breaks pytorchWithCuda unfortunately:
```
       > /nix/store/xddwv5ffbzw8gzrvzir6c78p1jgn33bl-gcc-wrapper-11.2.0/bin/g++ -DAT_PER_OPERATOR_HEADERS -DHAVE_MALLOC_USABLE_SIZE=1 -DHAVE_MMAP=1 -DHAVE_SHM_OPEN=1 -DHAVE_SHM_UNLINK=1 -DMINIZ_DISABLE_ZIP_READER_CRC32_CHECKS -DONNXIFI_ENABLE_EXT=1 -DONNX_ML=1 -DONNX_NAMESPACE=onnx_torch -DTORCH_CUDA_BUILD_MAIN_LIB -DUSE_C10D_GLOO -DUSE_C10D_NCCL -DUSE_CUDA -DUSE_DISTRIBUTED -DUSE_EXTERNAL_MZCRC -DUSE_NCCL -DUSE_RPC -DUSE_TENSORPIPE -D_FILE_OFFSET_BITS=64 -Dtorch_cuda_EXPORTS -I/build/source/build/aten/src -I/build/source/aten/src -I/build/source/build -I/build/source -I/build/source/cmake/../third_party/cudnn_frontend/include -I/build/source/third_party/onnx -I/build/source/build/third_party/onnx -I/build/source/third_party/foxi -I/build/source/build/third_party/foxi -I/build/source/build/include -I/build/source/torch/csrc/distributed -I/build/source/aten/src/THC -I/build/source/aten/src/ATen/cuda -I/build/source/build/caffe2/aten/src -I/build/source/aten/../third_party/catch/single_include -I/build/source/aten/src/ATen/.. -I/build/source/c10/cuda/../.. -I/build/source/c10/.. -I/build/source/third_party/tensorpipe -I/build/source/build/third_party/tensorpipe -I/build/source/third_party/tensorpipe/third_party/libnop/include -I/build/source/torch/csrc/api -I/build/source/torch/csrc/api/include -isystem /build/source/build/third_party/gloo -isystem /build/source/cmake/../third_party/gloo -isystem /build/source/third_party/protobuf/src -isystem /build/source/third_party/gemmlowp -isystem /build/source/third_party/neon2sse -isystem /build/source/third_party/XNNPACK/include -isystem /build/source/cmake/../third_party/eigen -isystem /nix/store/hym1n0ygqp9wcm7pxn4sfrql3fg7xa09-python3-3.9.12/include/python3.9 -isystem /nix/store/lwk6w9022x0rn7v9jf4lraxyykb3yqzf-python3.9-numpy-1.21.5/lib/python3.9/site-packages/numpy/core/include -isystem /build/source/cmake/../third_party/pybind11/include -isystem /nix/store/8z8jvyv62aqj8i4yi4vnkr30yxbd9aa4-cudatoolkit-11.6.1-unsplit/include -isystem /build/source/third_party/ideep/mkl-dnn/third_party/oneDNN/include -isystem /build/source/third_party/ideep/include -Wno-deprecated -fvisibility-inlines-hidden -DUerror: builder for '/nix/store/bnws5rsywq0pjgada9hmphbkifcpdjar-python3.9-pytorch-1.11.0.drv' failed with exit code 1;           [20/96]
       last 10 log lines:
       > [4387/4887] Building CXX object caffe2/CMakeFiles/torch_cuda.dir/__/aten/src/ATen/cuda/detail/CUDAHooks.cpp.oX2.cpp.oo
       > FAILED: caffe2/CMakeFiles/torch_cuda.dir/__/aten/src/ATen/cuda/detail/CUDAHooks.cpp.o
       > /nix/store/xddwv5ffbzw8gzrvzir6c78p1jgn33bl-gcc-wrapper-11.2.0/bin/g++ -DAT_PER_OPERATOR_HEADERS -DHAVE_MALLOC_USABLE_SIZE=1 -D
HAVE_MMAP=1 -DHAVE_SHM_OPEN=1 -DHAVE_SHM_UNLINK=1 -DMINIZ_DISABLE_ZIP_READER_CRC32_CHECKS -DONNXIFI_ENABLE_EXT=1 -DONNX_ML=1 -DONNX_NAME
SPACE=onnx_torch -DTORCH_CUDA_BUILD_MAIN_LIB -DUSE_C10D_GLOO -DUSE_C10D_NCCL -DUSE_CUDA -DUSE_DISTRIBUTED -DUSE_EXTERNAL_MZCRC -DUSE_NCC
L -DUSE_RPC -DUSE_TENSORPIPE -D_FILE_OFFSET_BITS=64 -Dtorch_cuda_EXPORTS -I/build/source/build/aten/src -I/build/source/aten/src -I/buil
d/source/build -I/build/source -I/build/source/cmake/../third_party/cudnn_frontend/include -I/build/source/third_party/onnx -I/build/sou
rce/build/third_party/onnx -I/build/source/third_party/foxi -I/build/source/build/third_party/foxi -I/build/source/build/include -I/buil
d/source/torch/csrc/distributed -I/build/source/aten/src/THC -I/build/source/aten/src/ATen/cuda -I/build/source/build/caffe2/aten/src -I
/build/source/aten/../third_party/catch/single_include -I/build/source/aten/src/ATen/.. -I/build/source/c10/cuda/../.. -I/build/source/c
10/.. -I/build/source/third_party/tensorpipe -I/build/source/build/third_party/tensorpipe -I/build/source/third_party/tensorpipe/third_p
arty/libnop/include -I/build/source/torch/csrc/api -I/build/source/torch/csrc/api/include -isystem /build/source/build/third_party/gloo
-isystem /build/source/cmake/../third_party/gloo -isystem /build/source/third_party/protobuf/src -isystem /build/source/third_party/gemm
lowp -isystem /build/source/third_party/neon2sse -isystem /build/source/third_party/XNNPACK/include -isystem /build/source/cmake/../thir
d_party/eigen -isystem /nix/store/hym1n0ygqp9wcm7pxn4sfrql3fg7xa09-python3-3.9.12/include/python3.9 -isystem /nix/store/lwk6w9022x0rn7v9
jf4lraxyykb3yqzf-python3.9-numpy-1.21.5/lib/python3.9/site-packages/numpy/core/include -isystem /build/source/cmake/../third_party/pybin
d11/include -isystem /nix/store/8z8jvyv62aqj8i4yi4vnkr30yxbd9aa4-cudatoolkit-11.6.1-unsplit/include -isystem /build/source/third_party/i
deep/mkl-dnn/third_party/oneDNN/include -isystem /build/source/third_party/ideep/include -Wno-deprecated -fvisibility-inlines-hidden -DU
SE_PTHREADPOOL -fopenmp -DNDEBUG -DUSE_KINETO -DUSE_FBGEMM -DUSE_QNNPACK -DUSE_PYTORCH_QNNPACK -DUSE_XNNPACK -DSYMBOLICATE_MOBILE_DEBUG_
HANDLE -DEDGE_PROFILER_USE_KINETO -O2 -fPIC -Wno-narrowing -Wall -Wextra -Werror=return-type -Wno-missing-field-initializers -Wno-type-l
imits -Wno-array-bounds -Wno-unknown-pragmas -Wno-sign-compare -Wno-unused-parameter -Wno-unused-function -Wno-unused-result -Wno-unused
-local-typedefs -Wno-strict-overflow -Wno-strict-aliasing -Wno-error=deprecated-declarations -Wno-stringop-overflow -Wno-psabi -Wno-erro
r=pedantic -Wno-error=redundant-decls -Wno-error=old-style-cast -fdiagnostics-color=always -faligned-new -Wno-unused-but-set-variable -W
no-maybe-uninitialized -fno-math-errno -fno-trapping-math -Werror=format -Werror=cast-function-type -Wno-stringop-overflow -DHAVE_AVX512
_CPU_DEFINITION -DHAVE_AVX2_CPU_DEFINITION -O3 -DNDEBUG -DNDEBUG -fPIC -DCAFFE2_USE_GLOO -DTH_HAVE_THREAD -Wall -Wextra -Wno-unused-para
meter -Wno-unused-variable -Wno-unused-function -Wno-unused-result -Wno-unused-local-typedefs -Wno-missing-field-initializers -Wno-write
-strings -Wno-unknown-pragmas -Wno-type-limits -Wno-array-bounds -Wno-sign-compare -Wno-strict-overflow -Wno-strict-aliasing -Wno-error=
deprecated-declarations -Wno-missing-braces -Wno-maybe-uninitialized -fvisibility=hidden -O2 -DTORCH_CUDA_BUILD_MAIN_LIB -std=gnu++14 -M
D -MT caffe2/CMakeFiles/torch_cuda.dir/__/aten/src/ATen/cuda/detail/CUDAHooks.cpp.o -MF caffe2/CMakeFiles/torch_cuda.dir/__/aten/src/ATe
n/cuda/detail/CUDAHooks.cpp.o.d -o caffe2/CMakeFiles/torch_cuda.dir/__/aten/src/ATen/cuda/detail/CUDAHooks.cpp.o -c /build/source/aten/s
rc/ATen/cuda/detail/CUDAHooks.cpp
       > In file included from /build/source/aten/src/ATen/cuda/detail/CUDAHooks.cpp:24:
       > /nix/store/zq6dnx34n5rssqgjlpgkw3gy3vlg3qwx-magma-2.6.2/include/magma_v2.h:17:10: fatal error: magma_config.h: No such file or
directory
       >    17 | #include "magma_config.h"
       >       |          ^~~~~~~~~~~~~~~~
       > compilation terminated.
       > [4446/4887] Building CXX object caffe2/CMakeFiles/torch_cpu.dir/__/aten/src/ATen/native/cpu/BinaryOpsKernel.cpp.AVX512.cpp.o[Kc
pp.AVX512.cpp.o
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/bnws5rsywq0pjgada9hmphbkifcpdjar-python3.9-pytorch-1.11.0.drv'.
error: 2 dependencies of derivation '/nix/store/nixbp2fpbzh1zmkdcfsq51562acxfvgr-review-shell.drv' failed to build
```
