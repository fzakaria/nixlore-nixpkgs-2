From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update JAX
Date: Thu, 20 Apr 2023 14:33:39 +0000
Message-ID: <227145.c1516441223@nixpkgs.nixlore.dev>
In-Reply-To: <227145@nixpkgs.nixlore.dev>
References: <227145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227145#issuecomment-1516441223
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, interesting... this may indeed be something along the lines of [google/jax#9534](https://github.com/google/jax/issues/9534). Can you share the full logs?

Yes, this was the issue I referenced in my previous comment.
Here is the full log:
```
Extracting Bazel installation...
INFO: Options provided by the client:
  Inherited 'common' options: --isatty=1 --terminal_columns=0
INFO: Reading rc options for 'build' from /build/source/.bazelrc:
  Inherited 'common' options: --experimental_repo_remote_exec
INFO: Reading rc options for 'build' from /nix/store/0g9gy9xkf7b1s63xcnixg791csykngam-bazel-rc:
  'build' options: --distdir=/nix/store/wb9xbqzamd1xs6wcal0945wfplhsrxds-bazel-deps --extra_toolchains=@bazel_tools//tools/jdk:nonprebuilt_toolchain_definition --tool_java_runtime_version=local_jdk_11 --java_runtime_version=local_jdk_11
INFO: Reading rc options for 'build' from /build/source/.bazelrc:
  'build' options: --nocheck_visibility --apple_platform_type=macos --macos_minimum_os=10.14 --announce_rc --define open_source_build=true --spawn_strategy=standalone --enable_platform_specific_config --experimental_cc_shared_library --define=no_aws_support=true --define=no_gcp_support=true --define=no_hdfs_support=true --define=no_kafka_support=true --define=no_ignite_support=true --define=grpc_no_ares=true --define=tsl_link_protobuf=true -c opt --config=short_logs --copt=-DMLIR_PYTHON_PACKAGE_PREFIX=jaxlib.mlir. --@xla//xla/python:enable_gpu=false --@xla//xla/python:enable_tpu=false --@xla//xla/python:enable_plugin_device=false
INFO: Reading rc options for 'build' from /build/source/.jax_configure.bazelrc:
  'build' options: --strategy=Genrule=standalone --repo_env PYTHON_BIN_PATH=/nix/store/fdqpyj613dr0v1l1lrzqhzay7sk4xg87-python3-3.10.10/bin/python --action_env=PYENV_ROOT --python_path=/nix/store/fdqpyj613dr0v1l1lrzqhzay7sk4xg87-python3-3.10.10/bin/python --distinct_host_configuration=false --define PROTOBUF_INCLUDE_PATH=/nix/store/5jcrq43w3gl7s89jj1h0mg25v4rdbqz6-protobuf-3.20.3/include --action_env CUDA_TOOLKIT_PATH=/nix/store/7kh5pnpgydr3zmqc291gcp933h6f1ilw-cudatoolkit-11.7.0-merged --action_env CUDNN_INSTALL_PATH=/nix/store/1is7w0imd9qimnj25l8rpgiiimxwi9xb-cudatoolkit-11-cudnn-8.8.0 --action_env TF_CUDA_PATHS=/nix/store/7kh5pnpgydr3zmqc291gcp933h6f1ilw-cudatoolkit-11.7.0-merged,/nix/store/1is7w0imd9qimnj25l8rpgiiimxwi9xb-cudatoolkit-11-cudnn-8.8.0,/nix/store/vmcnmdli6p37nb557hycbspcvhlarrcm-nccl-2.16.5-1-cuda-11 --action_env TF_CUDA_VERSION=11.7 --action_env TF_CUDNN_VERSION=8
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
Analyzing: target //build:build_wheel (46 packages loaded, 137 targets configured)
Analyzing: target //build:build_wheel (166 packages loaded, 2377 targets configured)
INFO: Analyzed target //build:build_wheel (207 packages loaded, 14270 targets configured).

INFO: Found 1 target...
[0 / 114] [Prepa] BazelWorkspaceStatusAction stable-status.txt ... (15 actions, 0 running)
WARNING: An illegal reflective access operation has occurred
WARNING: Illegal reflective access by com.google.devtools.build.lib.unsafe.StringUnsafe (file:/build/tmp/install/7d05cf089e977a6774e1eeb2647bd32c/A-server.jar) to constructor java.lang.String(byte[],byte)
WARNING: Please consider reporting this to the maintainers of com.google.devtools.build.lib.unsafe.StringUnsafe
WARNING: Use --illegal-access=warn to enable warnings of further illegal reflective access operations
WARNING: All illegal access operations will be denied in a future release
ERROR: /build/output/external/com_google_absl/absl/strings/BUILD.bazel:547:11: Compiling absl/strings/internal/cordz_functions.cc failed: (Exit 1): crosstool_wrapper_driver_is_not_gcc failed: error executing command external/local_config_cuda/crosstool/clang/bin/crosstool_wrapper_driver_is_not_gcc -MD -MF bazel-out/k8-opt/bin/external/com_google_absl/absl/strings/_objs/cordz_functions/cordz_functions.pic.d ... (remaining 150 arguments skipped)
src/main/tools/process-wrapper-legacy.cc:80: "execvp(external/local_config_cuda/crosstool/clang/bin/crosstool_wrapper_driver_is_not_gcc, ...)": No such file or directory
ERROR: /build/output/external/com_google_absl/absl/synchronization/BUILD.bazel:29:11: Compiling absl/synchronization/internal/graphcycles.cc failed: (Exit 1): crosstool_wrapper_driver_is_not_gcc failed: error executing command external/local_config_cuda/crosstool/clang/bin/crosstool_wrapper_driver_is_not_gcc -MD -MF ... (remaining 151 arguments skipped)
src/main/tools/process-wrapper-legacy.cc:80: "execvp(external/local_config_cuda/crosstool/clang/bin/crosstool_wrapper_driver_is_not_gcc, ...)": No such file or directory
ERROR: /build/output/external/com_google_absl/absl/status/BUILD.bazel:31:11: Compiling absl/status/status_payload_printer.cc failed: (Exit 1): crosstool_wrapper_driver_is_not_gcc failed: error executing command external/local_config_cuda/crosstool/clang/bin/crosstool_wrapper_driver_is_not_gcc -MD -MF bazel-out/k8-opt/bin/external/com_google_absl/absl/status/_objs/status/status_payload_printer.pic.d ... (remaining 150 arguments skipped)
src/main/tools/process-wrapper-legacy.cc:80: "execvp(external/local_config_cuda/crosstool/clang/bin/crosstool_wrapper_driver_is_not_gcc, ...)": No such file or directory
ERROR: /build/output/external/com_google_absl/absl/synchronization/BUILD.bazel:69:11: Compiling absl/synchronization/mutex.cc failed: (Exit 1): crosstool_wrapper_driver_is_not_gcc failed: error executing command external/local_config_cuda/crosstool/clang/bin/crosstool_wrapper_driver_is_not_gcc -MD -MF bazel-out/k8-opt/bin/external/com_google_absl/absl/synchronization/_objs/synchronization/mutex.pic.d ... (remaining 150 arguments skipped)
src/main/tools/process-wrapper-legacy.cc:80: "execvp(external/local_config_cuda/crosstool/clang/bin/crosstool_wrapper_driver_is_not_gcc, ...)": No such file or directory
ERROR: /build/output/external/nsync/BUILD:467:11: Compiling platform/posix/src/per_thread_waiter.c failed: (Exit 1): crosstool_wrapper_driver_is_not_gcc failed: error executing command external/local_config_cuda/crosstool/clang/bin/crosstool_wrapper_driver_is_not_gcc -MD -MF bazel-out/k8-opt/bin/external/nsync/_objs/nsync_cpp/per_thread_waiter.pic.d ... (remaining 152 arguments skipped)
src/main/tools/process-wrapper-legacy.cc:80: "execvp(external/local_config_cuda/crosstool/clang/bin/crosstool_wrapper_driver_is_not_gcc, ...)": No such file or directory
ERROR: /build/output/external/com_google_absl/absl/strings/BUILD.bazel:1121:11: Compiling absl/strings/internal/str_format/float_conversion.cc failed: (Exit 1): crosstool_wrapper_driver_is_not_gcc failed: error executing command external/local_config_cuda/crosstool/clang/bin/crosstool_wrapper_driver_is_not_gcc -MD -MF bazel-out/k8-opt/bin/external/com_google_absl/absl/strings/_objs/str_format_internal/float_conversion.pic.d ... (remaining 150 arguments skipped)
src/main/tools/process-wrapper-legacy.cc:80: "execvp(external/local_config_cuda/crosstool/clang/bin/crosstool_wrapper_driver_is_not_gcc, ...)": No such file or directory
ERROR: /build/output/external/com_google_absl/absl/types/BUILD.bazel:153:11: Compiling absl/types/bad_optional_access.cc failed: (Exit 1): crosstool_wrapper_driver_is_not_gcc failed: error executing command external/local_config_cuda/crosstool/clang/bin/crosstool_wrapper_driver_is_not_gcc -MD -MF bazel-out/k8-opt/bin/external/com_google_absl/absl/types/_objs/bad_optional_access/bad_optional_access.pic.d ... (remaining 150 arguments skipped)
src/main/tools/process-wrapper-legacy.cc:80: "execvp(external/local_config_cuda/crosstool/clang/bin/crosstool_wrapper_driver_is_not_gcc, ...)": No such file or directory
Target //build:build_wheel failed to build
Use --verbose_failures to see the command lines of failed build steps.
INFO: Elapsed time: 9.833s, Critical Path: 0.57s
INFO: 1905 processes: 1867 internal, 38 local.
FAILED: Build did NOT complete successfully
FAILED: Build did NOT complete successfully
```
