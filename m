From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update JAX
Date: Thu, 01 Jun 2023 14:52:52 +0000
Message-ID: <227145.c1572208039@nixpkgs.nixlore.dev>
In-Reply-To: <227145@nixpkgs.nixlore.dev>
References: <227145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227145#issuecomment-1572208039
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All right, the `pytest` errors that were happening when building `jax` were caused by linking errors in `jaxlib` and `jaxlib-bin`.
Those are now solved and `jax` works fine with both `jaxlib` and `jaxlib-bin` !

The last problem that we have with this PR is `jaxlibWithCuda`:

```
❮ nix-build -A python310Packages.jaxlibWithCuda
these 2 derivations will be built:
  /nix/store/i0cfcs59rcrj28apvqpwq758yfxdmg8r-bazel-build-jaxlib-0.4.11.drv
  /nix/store/68py4y27yijzkmgjw8yjy06chfzksl28-python3.10-jaxlib-0.4.11.drv
building '/nix/store/i0cfcs59rcrj28apvqpwq758yfxdmg8r-bazel-build-jaxlib-0.4.11.drv'...
unpacking sources
unpacking source archive /nix/store/dff5rnri7p2rnghsh7rml3sp10lgpgnl-source
source root is source
patching sources
configuring
no configure script, doing nothing
building
patching script interpreter paths in ../output/external/xla/third_party/gpus/crosstool/clang/bin/crosstool_wrapper_driver_is_not_gcc.tpl
../output/external/xla/third_party/gpus/crosstool/clang/bin/crosstool_wrapper_driver_is_not_gcc.tpl: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/yhpwdgqsrfm5r4x7ycbgj04aq7063rli-python3-3.10.11/bin/python"
Extracting Bazel installation...
INFO: Options provided by the client:
  Inherited 'common' options: --isatty=1 --terminal_columns=0
INFO: Reading rc options for 'build' from /build/source/.bazelrc:
  Inherited 'common' options: --experimental_repo_remote_exec
INFO: Reading rc options for 'build' from /nix/store/jmpla6rjmslg60x08jsjly7g5nh0pc6h-bazel-rc:
  'build' options: --distdir=/nix/store/baffbimwcvaz7qzlqd6ra9vwyrv9k3yq-bazel-deps --extra_toolchains=@bazel_tools//tools/jdk:nonprebuilt_toolchain_definition --tool_java_runtime_version=local_jdk_11 --java_runtime_version=local_jdk_11
INFO: Reading rc options for 'build' from /build/source/.bazelrc:
  'build' options: --nocheck_visibility --apple_platform_type=macos --macos_minimum_os=10.14 --announce_rc --define open_source_build=true --spawn_strategy=standalone --enable_platform_specific_config --experimental_cc_shared_library --define=no_aws_support=true --define=no_gcp_support=true --define=no_hdfs_support=true --define=no_kafka_support=true --define=no_ignite_support=true --define=grpc_no_ares=true --define=tsl_link_protobuf=true -c opt --config=short_logs --copt=-DMLIR_PYTHON_PACKAGE_PREFIX=jaxlib.mlir. --@xla//xla/python:enable_gpu=false --@xla//xla/python:enable_tpu=false --@xla//xla/python:enable_plugin_device=false
INFO: Reading rc options for 'build' from /build/source/.jax_configure.bazelrc:
  'build' options: --strategy=Genrule=standalone --repo_env PYTHON_BIN_PATH=/nix/store/yhpwdgqsrfm5r4x7ycbgj04aq7063rli-python3-3.10.11/bin/python --action_env=PYENV_ROOT --python_path=/nix/store/yhpwdgqsrfm5r4x7ycbgj04aq7063rli-python3-3.10.11/bin/python --distinct_host_configuration=false --define PROTOBUF_INCLUDE_PATH=/nix/store/vhi6lzymql1vgdpql0c094s9f2m65nmf-protobuf-3.21.12/include --action_env CUDA_TOOLKIT_PATH=/nix/store/zm9hsigmlcrfj3f5197in6fwmrl31v1c-cudatoolkit-11.7.0-merged --action_env CUDNN_INSTALL_PATH=/nix/store/msbrpl4s23hprai5cx5lpaxp6ipwg2k0-cudatoolkit-11-cudnn-8.9.1 --action_env TF_CUDA_PATHS=/nix/store/zm9hsigmlcrfj3f5197in6fwmrl31v1c-cudatoolkit-11.7.0-merged,/nix/store/msbrpl4s23hprai5cx5lpaxp6ipwg2k0-cudatoolkit-11-cudnn-8.9.1,/nix/store/nkifi2vhgf2kfvnpykkldhpcapw9hqfp-nccl-2.16.5-1-cuda-11 --action_env TF_CUDA_VERSION=11.7 --action_env TF_CUDNN_VERSION=8
INFO: Found applicable config definition build:short_logs in file /build/source/.bazelrc: --output_filter=DONT_MATCH_ANYTHING
INFO: Found applicable config definition build:avx_posix in file /build/source/.bazelrc: --copt=-mavx --host_copt=-mavx
INFO: Found applicable config definition build:cuda in file /build/source/.bazelrc: --repo_env TF_NEED_CUDA=1 --action_env TF_CUDA_COMPUTE_CAPABILITIES=sm_52,sm_60,sm_70,compute_80 --crosstool_top=@local_config_cuda//crosstool:toolchain --@local_config_cuda//:enable_cuda --@xla//xla/python:enable_gpu=true --@xla//xla/python:jax_cuda_pip_rpaths=true --define=xla_python_enable_gpu=true
INFO: Found applicable config definition build:cuda in file /build/source/.jax_configure.bazelrc: --action_env TF_CUDA_COMPUTE_CAPABILITIES=sm_60,sm_61,sm_62,sm_70,sm_72,sm_75,sm_80,sm_86
INFO: Found applicable config definition build:mkl_open_source_only in file /build/source/.bazelrc: --define=tensorflow_mkldnn_contraction_kernel=1
INFO: Found applicable config definition build:linux in file /build/source/.bazelrc: --config=posix --copt=-Wno-unknown-warning-option --copt=-Wno-stringop-truncation --copt=-Wno-array-parameter
INFO: Found applicable config definition build:posix in file /build/source/.bazelrc: --copt=-fvisibility=hidden --copt=-Wno-sign-compare --cxxopt=-std=c++17 --host_cxxopt=-std=c++17
DEBUG: /build/output/external/xla/third_party/repo.bzl:132:14:
Warning: skipping import of repository 'tf_runtime' because it already exists.
DEBUG: /build/output/external/xla/third_party/repo.bzl:132:14:
Warning: skipping import of repository 'llvm-raw' because it already exists.
Loading:
Loading: 2 packages loaded
Analyzing: target //build:build_wheel (3 packages loaded, 0 targets configured)
Analyzing: target //build:build_wheel (141 packages loaded, 1201 targets configured)
INFO: Analyzed target //build:build_wheel (208 packages loaded, 14719 targets configured).

INFO: Found 1 target...
[0 / 117] [Prepa] Expanding template build/build_wheel ... (11 actions, 0 running)
WARNING: An illegal reflective access operation has occurred
WARNING: Illegal reflective access by com.google.devtools.build.lib.unsafe.StringUnsafe (file:/build/tmp/install/27d98e53cd5529c3149876a89814869b/A-server.jar) to constructor java.lang.String(byte[],byte)
WARNING: Please consider reporting this to the maintainers of com.google.devtools.build.lib.unsafe.StringUnsafe
WARNING: Use --illegal-access=warn to enable warnings of further illegal reflective access operations
WARNING: All illegal access operations will be denied in a future release
ERROR: /build/output/external/nsync/BUILD:467:11: Compiling internal/common.c failed: (Exit 1): crosstool_wrapper_driver_is_not_gcc failed: error executing command external/local_config_cuda/crosstool/clang/bin/crosstool_wrapper_driver_is_not_gcc -MD -MF bazel-out/k8-opt/bin/external/nsync/_objs/nsync_cpp/common.pic.d ... (remaining 152 arguments skipped)
src/main/tools/process-wrapper-legacy.cc:80: "execvp(external/local_config_cuda/crosstool/clang/bin/crosstool_wrapper_driver_is_not_gcc, ...)": No such file or directory
ERROR: /build/output/external/nsync/BUILD:467:11: Compiling internal/cv.c failed: (Exit 1): crosstool_wrapper_driver_is_not_gcc failed: error executing command external/local_config_cuda/crosstool/clang/bin/crosstool_wrapper_driver_is_not_gcc -MD -MF bazel-out/k8-opt/bin/external/nsync/_objs/nsync_cpp/cv.pic.d ... (remaining 152 arguments skipped)
src/main/tools/process-wrapper-legacy.cc:80: "execvp(external/local_config_cuda/crosstool/clang/bin/crosstool_wrapper_driver_is_not_gcc, ...)": No such file or directory
ERROR: /build/output/external/nsync/BUILD:467:11: Compiling internal/counter.c failed: (Exit 1): crosstool_wrapper_driver_is_not_gcc failed: error executing command external/local_config_cuda/crosstool/clang/bin/crosstool_wrapper_driver_is_not_gcc -MD -MF bazel-out/k8-opt/bin/external/nsync/_objs/nsync_cpp/counter.pic.d ... (remaining 152 arguments skipped)
src/main/tools/process-wrapper-legacy.cc:80: "execvp(external/local_config_cuda/crosstool/clang/bin/crosstool_wrapper_driver_is_not_gcc, ...)": No such file or directory
ERROR: /build/output/external/nsync/BUILD:467:11: Compiling platform/linux/src/nsync_semaphore_futex.c failed: (Exit 1): crosstool_wrapper_driver_is_not_gcc failed: error executing command external/local_config_cuda/crosstool/clang/bin/crosstool_wrapper_driver_is_not_gcc -MD -MF bazel-out/k8-opt/bin/external/nsync/_objs/nsync_cpp/nsync_semaphore_futex.pic.d ... (remaining 152 arguments skipped)
src/main/tools/process-wrapper-legacy.cc:80: "execvp(external/local_config_cuda/crosstool/clang/bin/crosstool_wrapper_driver_is_not_gcc, ...)": No such file or directory
ERROR: /build/output/external/nsync/BUILD:467:11: Compiling internal/debug.c failed: (Exit 1): crosstool_wrapper_driver_is_not_gcc failed: error executing command external/local_config_cuda/crosstool/clang/bin/crosstool_wrapper_driver_is_not_gcc -MD -MF bazel-out/k8-opt/bin/external/nsync/_objs/nsync_cpp/debug.pic.d ... (remaining 152 arguments skipped)
src/main/tools/process-wrapper-legacy.cc:80: "execvp(external/local_config_cuda/crosstool/clang/bin/crosstool_wrapper_driver_is_not_gcc, ...)": No such file or directory
ERROR: /build/output/external/com_google_absl/absl/base/BUILD.bazel:53:11: Compiling absl/base/log_severity.cc failed: (Exit 1): crosstool_wrapper_driver_is_not_gcc failed: error executing command external/local_config_cuda/crosstool/clang/bin/crosstool_wrapper_driver_is_not_gcc -MD -MF bazel-out/k8-opt/bin/external/com_google_absl/absl/base/_objs/log_severity/log_severity.pic.d ... (remaining 150 arguments skipped)
src/main/tools/process-wrapper-legacy.cc:80: "execvp(external/local_config_cuda/crosstool/clang/bin/crosstool_wrapper_driver_is_not_gcc, ...)": No such file or directory
ERROR: /build/output/external/nsync/BUILD:467:11: Compiling internal/sem_wait.c failed: (Exit 1): crosstool_wrapper_driver_is_not_gcc failed: error executing command external/local_config_cuda/crosstool/clang/bin/crosstool_wrapper_driver_is_not_gcc -MD -MF bazel-out/k8-opt/bin/external/nsync/_objs/nsync_cpp/sem_wait.pic.d ... (remaining 152 arguments skipped)
src/main/tools/process-wrapper-legacy.cc:80: "execvp(external/local_config_cuda/crosstool/clang/bin/crosstool_wrapper_driver_is_not_gcc, ...)": No such file or directory
ERROR: /build/output/external/nsync/BUILD:467:11: Compiling platform/c++11/src/time_rep_timespec.cc failed: (Exit 1): crosstool_wrapper_driver_is_not_gcc failed: error executing command external/local_config_cuda/crosstool/clang/bin/crosstool_wrapper_driver_is_not_gcc -MD -MF bazel-out/k8-opt/bin/external/nsync/_objs/nsync_cpp/time_rep_timespec.pic.d ... (remaining 153 arguments skipped)
src/main/tools/process-wrapper-legacy.cc:80: "execvp(external/local_config_cuda/crosstool/clang/bin/crosstool_wrapper_driver_is_not_gcc, ...)": No such file or directory
Target //build:build_wheel failed to build
Use --verbose_failures to see the command lines of failed build steps.
INFO: Elapsed time: 6.135s, Critical Path: 0.10s
INFO: 47 processes: 43 internal, 4 local.
FAILED: Build did NOT complete successfully
FAILED: Build did NOT complete successfully
```
