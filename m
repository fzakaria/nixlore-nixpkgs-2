From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: 11.7.0 -> 11.8.0
Date: Tue, 29 Nov 2022 20:48:00 +0000
Message-ID: <203658.c1331283646@nixpkgs.nixlore.dev>
In-Reply-To: <203658@nixpkgs.nixlore.dev>
References: <203658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203658#issuecomment-1331283646
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately jaxlib and tensorflow are not building with `cudaPackages_11_8`:
```
error: builder for '/nix/store/62finb3kna75nyv001qkhjgvv44z4d92-bazel-build-jaxlib-0.3.22.drv' failed with exit code 1;
       last 10 log lines:
       > ERROR: /build/output/external/local_config_cuda/cuda/BUILD:238:8: Executing genrule @local_config_cuda//cuda:cuda-include failed: (Exit 1): bash failed: error executing command /nix/store/dsd5gz46hdbdk2rfdimqddhq6m8m8fqs-bash-5.1-p16/bin/bash -c ... (remaining 1 argument skipped)
       > cp: cannot stat '/nix/store/xzr4m07l1ix0820xbn6jzb5297l13w1v-cudatoolkit-11.8.0-merged/include/./include': No such file or directory
       > Target //build:build_wheel failed to build
       > Use --verbose_failures to see the command lines of failed build steps.
       > ERROR: /build/output/external/local_config_cuda/cuda/BUILD:50:20 Middleman _middlemen/@local_Uconfig_Ucuda_S_Scuda_Ccuda_Uheaders-BazelCppSemantics_build_arch_k8-opt failed: (Exit 1): bash failed: error executing command /nix/store/dsd5gz46hdbdk2rfdimqddhq6m8m8fqs-bash-5.1-p16/bin/bash -c ... (remaining 1 argument skipped$
       > INFO: Elapsed time: 12.196s, Critical Path: 0.22s
       > INFO: 160 processes: 109 internal, 51 local.
       > FAILED: Build did NOT complete successfully
       > FAILED: Build did NOT complete successfully
       >
       For full logs, run 'nix log /nix/store/62finb3kna75nyv001qkhjgvv44z4d92-bazel-build-jaxlib-0.3.22.drv'.
error: 1 dependencies of derivation '/nix/store/6w3k908mfqibs8c95mpg0bhis0kiw7gh-python3.10-jaxlib-0.3.22.drv' failed to build
error: builder for '/nix/store/0sxp0qsd0ay4y1x6xm9i6vvmszfpm28f-tensorflow-gpu-2.10.0.drv' failed with exit code 1;
       last 10 log lines:
       > WARNING: Use --illegal-access=warn to enable warnings of further illegal reflective access operations
       > WARNING: All illegal access operations will be denied in a future release
       > ERROR: /build/output/external/local_config_cuda/cuda/BUILD:1651:8: Executing genrule @local_config_cuda//cuda:cuda-extras failed: (Exit 1): bash failed: error executing command /nix/store/dsd5gz46hdbdk2rfdimqddhq6m8m8fqs-bash-5.1-p16/bin/bash -c ... (remaining 1 argument skipped)
       > cp: cannot stat '/nix/store/xzr4m07l1ix0820xbn6jzb5297l13w1v-cudatoolkit-11.8.0-merged/include/./include': No such file or directory
       > ERROR: /build/output/external/local_config_cuda/cuda/BUILD:199:20 Middleman _middlemen/@local_Uconfig_Ucuda_S_Scuda_Ccupti_Uheaders-BazelCppSemantics_build_arch_k8-opt failed: (Exit 1): bash failed: error executing command /nix/store/dsd5gz46hdbdk2rfdimqddhq6m8m8fqs-bash-5.1-p16/bin/bash -c ... (remaining 1 argument skippd)
       > INFO: Elapsed time: 16.310s, Critical Path: 0.42s
       > INFO: 319 processes: 318 internal, 1 local.
       > FAILED: Build did NOT complete successfully
       > FAILED: Build did NOT complete successfully
       >
       For full logs, run 'nix log /nix/store/0sxp0qsd0ay4y1x6xm9i6vvmszfpm28f-tensorflow-gpu-2.10.0.drv'.
error: 1 dependencies of derivation '/nix/store/5nwhghv8yfh88mb9sw7jdg6whqrzlxgl-python3.10-tensorflow-gpu-2.10.0.drv' failed to build

4 packages marked as broken and skipped:
cudaPackages.nvidia_driver python310Packages.pytorchWithCuda python39Packages.pytorchWithCuda truecrack-cuda

5 packages failed to build:
mathematica-cuda python310Packages.jaxlibWithCuda python310Packages.tensorflowWithCuda python39Packages.jaxlibWithCuda python39Packages.tensorflowWithCuda

63 packages built:
colmapWithCuda cudaPackages.cuda_cccl cudaPackages.cuda_cudart cudaPackages.cuda_cuobjdump cudaPackages.cuda_cupti cudaPackages.cuda_cuxxfilt cudaPackages.cuda_demo_suite cudaPackages.cuda_documentation cudaPackages.cuda_gdb cudaPackages.cuda_memcheck cudaPackages.cuda_nsight cudaPackages.cuda_nvcc cudaPackages.cuda_nvdisasm cudaPa
ckages.cuda_nvml_dev cudaPackages.cuda_nvprof cudaPackages.cuda_nvprune cudaPackages.cuda_nvrtc cudaPackages.cuda_nvtx cudaPackages.cuda_nvvp cudaPackages.cuda_profiler_api cudaPackages.cuda_sanitizer_api cudaPackages.cudatoolkit cudaPackages.cudnn cudaPackages.cutensor cudaPackages.fabricmanager cudaPackages.libcublas cudaPackages
.libcufft cudaPackages.libcufile cudaPackages.libcurand cudaPackages.libcusolver cudaPackages.libcusparse cudaPackages.libnpp cudaPackages.libnvidia_nscq cudaPackages.libnvjpeg cudaPackages.nccl cudaPackages.nsight_compute cudaPackages.nsight_systems cudaPackages.nvidia_fs forge gpu-burn gromacsCudaMpi gwe katagoWithCuda librealsen
seWithCuda magma nvtop nvtop-nvidia python310Packages.TheanoWithCuda python310Packages.cupy python310Packages.numbaWithCuda python310Packages.pycuda python310Packages.pynvml python310Packages.pyrealsense2WithCuda python310Packages.torchWithCuda python39Packages.TheanoWithCuda python39Packages.cupy python39Packages.numbaWithCuda pyt
hon39Packages.pycuda python39Packages.pynvml python39Packages.pyrealsense2WithCuda python39Packages.torchWithCuda xgboostWithCuda xpraWithNvenc
```
The error seems to be the same thing in both cases:
```
cp: cannot stat '/nix/store/xzr4m07l1ix0820xbn6jzb5297l13w1v-cudatoolkit-11.8.0-merged/include/./include': No such file or directory
```
@NixOS/cuda-maintainers anyone have any ideas what could be different between 11.7 and 11.8 here?
