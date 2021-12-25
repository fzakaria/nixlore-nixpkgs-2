From: "dmayle" <dmayle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python39Packages.tensorflowWithCuda fails to build: can't load dynamic library libcudart.so.11.0
Date: Sat, 25 Dec 2021 06:00:42 +0000
Message-ID: <152064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152064
X-GitHub-Login: dmayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Trying to build tensorFlowWithCuda fails.  tensorflow-bin works just fine.  I tried just using vanilla tensorflowWithCuda, and I've tried overriding tensorflow myself.  They both fail with the same error.

### Steps To Reproduce
Steps to reproduce the behavior:
1. I'm using the following shell.nix with direnv:
```
{ pkgs ? import <nixpkgs> { config.allowUnfree = true; }}:

pkgs.mkShell {
  nativeBuildInputs = with pkgs; [
    python39
    python39Packages.pandas
    python39Packages.matplotlib
    python39Packages.Keras
    (python39Packages.tensorflow.override {
      cudaSupport = true;
      cudaCapabilities = [ "sm_86" "compute_86" ];
      cudatoolkit = cudatoolkit_11_4;
      cudnn = cudnn_cudatoolkit_11_4;
    })
  ];
}
```
### Expected behavior
I expect the build to succeed.

### Screenshots
```
[19,513 / 22,417] Compiling tensorflow/core/kernels/cwise_op_bitwise_or.cc; 20s local ... (16 actions, 15 running)
[20,240 / 22,417] Compiling tensorflow/core/kernels/mkl/mkl_cwise_ops_common.cc; 64s local ... (16 actions, 15 running)
[22,233 / 22,417] Compiling tensorflow/core/kernels/unique_op_gpu_2.cu.cc; 38s local ... (16 actions, 15 running)
ERROR: /build/source/tensorflow/python/keras/api/BUILD:133:19: Executing genrule //tensorflow/python/keras/api:keras_python_api_gen_compat_v1 failed (Segmentation fault): bash failed: error executing command /nix/store/w784457wsj04v7fa7n7l62p5gpfh2dv6-bash/bin/bash -c ... (remaining 1 argument(s) skipped)
2021-12-24 03:35:49.567682: W tensorflow/stream_executor/platform/default/dso_loader.cc:64] Could not load dynamic library 'libcudart.so.11.0'; dlerror: libcudart.so.11.0: cannot open shared object file: No such file or directory
2021-12-24 03:35:49.567705: I tensorflow/stream_executor/cuda/cudart_stub.cc:29] Ignore above cudart dlerror if you do not have a GPU set up on your machine.
ERROR: /build/source/tensorflow/python/tools/BUILD:98:10 Executing genrule //tensorflow/python/keras/api:keras_python_api_gen_compat_v1 failed (Segmentation fault): bash failed: error executing command /nix/store/w784457wsj04v7fa7n7l62p5gpfh2dv6-bash/bin/bash -c ... (remaining 1 argument(s) skipped)
INFO: Elapsed time: 2749.253s, Critical Path: 167.37s
INFO: 22472 processes: 7712 internal, 14760 local.
FAILED: Build did NOT complete successfully
FAILED: Build did NOT complete successfully

error: builder for '/nix/store/yyf7k1qf9l6mm7q14cvbda5h6l2dwav3-tensorflow-gpu-2.7.0.drv' failed with exit code 1;
       last 10 log lines:
       > [22,233 / 22,417] Compiling tensorflow/core/kernels/unique_op_gpu_2.cu.cc; 38s local ... (16 actions, 15 running)
       > ERROR: /build/source/tensorflow/python/keras/api/BUILD:133:19: Executing genrule //tensorflow/python/keras/api:keras_python_api_gen_compat_v1 failed (Segmentation fault): bash failed: error executing command /nix/store/w784457wsj04v7fa7n7l62p5gpfh2dv6-bash/bin/bash -c ... (remaining 1 argument(s) skipped)
       > 2021-12-24 03:35:49.567682: W tensorflow/stream_executor/platform/default/dso_loader.cc:64] Could not load dynamic library 'libcudart.so.11.0'; dlerror: libcudart.so.11.0: cannot open shared object file: No such file or directory
       > 2021-12-24 03:35:49.567705: I tensorflow/stream_executor/cuda/cudart_stub.cc:29] Ignore above cudart dlerror if you do not have a GPU set up on your machine.
       > ERROR: /build/source/tensorflow/python/tools/BUILD:98:10 Executing genrule //tensorflow/python/keras/api:keras_python_api_gen_compat_v1 failed (Segmentation fault): bash failed: error executing command /nix/store/w784457wsj04v7fa7n7l62p5gpfh2dv6-bash/bin/bash -c ... (remaining 1 argument(s) skipped)
       > INFO: Elapsed time: 2749.253s, Critical Path: 167.37s
       > INFO: 22472 processes: 7712 internal, 14760 local.
       > FAILED: Build did NOT complete successfully
       > FAILED: Build did NOT complete successfully
       > 
       For full logs, run 'nix log /nix/store/yyf7k1qf9l6mm7q14cvbda5h6l2dwav3-tensorflow-gpu-2.7.0.drv'.
error: 1 dependencies of derivation '/nix/store/gyzm08gbvmh316fm7gwm4qcq4cqcm094-python3.9-tensorflow-gpu-2.7.0.drv' failed to build
```
### Additional context
Add any other context about the problem here.

### Notify maintainers
@jyp @abbradar

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.84, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(douglas): `"home-manager"`
 - channels(root): `"nixos-22.05pre338911.03ec468b140"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/152064
