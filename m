From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39Packages.google-auth-oauthlib: 0.4.6 -> 0.5.1
Date: Mon, 28 Mar 2022 21:38:36 +0000
Message-ID: <166062.c1081178611@nixpkgs.nixlore.dev>
In-Reply-To: <166062@nixpkgs.nixlore.dev>
References: <166062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166062#issuecomment-1081178611
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are the failure logs:
```
error: builder for '/nix/store/br979lsywblaxl1wk7ifx642klj1jrls-python3.9-pytorch-1.10.2.drv' failed with exit code 1;
       last 10 log lines:
       > CMake Error at cmake/public/cuda.cmake:42 (message):
       >   PyTorch requires CUDA 10.2 or above.
       > Call Stack (most recent call first):
       >   cmake/Dependencies.cmake:1191 (include)
       >   CMakeLists.txt:653 (include)
       >
       >
       > -- Configuring incomplete, errors occurred!
       > See also "/build/source/build/CMakeFiles/CMakeOutput.log".
       > See also "/build/source/build/CMakeFiles/CMakeError.log".
       For full logs, run 'nix log /nix/store/br979lsywblaxl1wk7ifx642klj1jrls-python3.9-pytorch-1.10.2.drv'.
[1/11/63 built (1 failed)] building python3.9-pytorch-1.10.2 (buildPhase):       |         ^~~~~~~
[1/11/63 built (1 failed)] building python3.9-pytorch-1.10.2 (buildPhase):       |       ^~~~
error: builder for '/nix/store/ghwfxkh7flkk4cgg6bjq6rs87ssrx2kl-python3.9-pytorch-lightning-1.5.8.drv' failed with exit code 1;
       last 10 log lines:
       > removing build/bdist.linux-x86_64/wheel
       > Finished executing setuptoolsBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/source/dist /build/source
       > Processing ./pytorch_lightning-1.5.8-py3-none-any.whl
       > Requirement already satisfied: torch>=1.7.* in /nix/store/s3sj6sz9fcrmrd8ggpb058f6lksbqwla-python3.9-pytorch-1.10.2/lib/python3.9/site-packages (from pytorch-lightning==1.5.8) (1.10.2)
       > Requirement already satisfied: tqdm>=4.41.0 in /nix/store/vl86xapfvh98nid5vs72xr055alwal3k-python3.9-tqdm-4.62.3/lib/python3.9/site-packages (from pytorch-lightning==1.5.8) (4.62.3)
       > ERROR: Could not find a version that satisfies the requirement torchmetrics>=0.4.1 (from pytorch-lightning) (from versions: none)
       > ERROR: No matching distribution found for torchmetrics>=0.4.1
       For full logs, run 'nix log /nix/store/ghwfxkh7flkk4cgg6bjq6rs87ssrx2kl-python3.9-pytorch-lightning-1.5.8.drv'.
error: builder for '/nix/store/mj59jp226kalrra5pl886qqg3bzmf6ig-python3.9-treeo-0.4.0.drv' failed with exit code 1;
       last 10 log lines:
       > Successfully built treeo
       > Finished creating a wheel...
       > Finished executing pipBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/source/dist /build/source
       > Processing ./treeo-0.0.4-py3-none-any.whl
       > Requirement already satisfied: typing-extensions in /nix/store/7dlrj4c3cv1r9n7zhmillxikm25gd84j-python3.9-typing-extensions-4.0.1/lib/python3.9/site-packages (from treeo==0.0.4) (4.0.1)
       > ERROR: Could not find a version that satisfies the requirement jax<0.3.0,>=0.2.18 (from treeo) (from versions: none)
       > ERROR: No matching distribution found for jax<0.3.0,>=0.2.18
       For full logs, run 'nix log /nix/store/mj59jp226kalrra5pl886qqg3bzmf6ig-python3.9-treeo-0.4.0.drv'.
error: builder for '/nix/store/p0pv3k1x54cnvxhlns17b89n14947gwk-python3.9-pytorch-metric-learning-1.1.0.drv' failed with exit code 2;
       last 10 log lines:
       >
       > src/pytorch_metric_learning/utils/common_functions.py:396
       >   /build/source/src/pytorch_metric_learning/utils/common_functions.py:396: DeprecationWarning: invalid escape sequence \.
       >     epoch_regex = regex_wrapper("[0-9]+\.pth$")
       >
       > -- Docs: https://docs.pytest.org/en/stable/warnings.html
       > =========================== short test summary info ============================
       > ERROR tests/utils/test_inference.py
       > !!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
       > ================== 7 deselected, 3 warnings, 1 error in 1.62s ==================
       For full logs, run 'nix log /nix/store/p0pv3k1x54cnvxhlns17b89n14947gwk-python3.9-pytorch-metric-learning-1.1.0.drv'.
error: builder for '/nix/store/5jfaiiiz9vx8w6mpwyzsd4x04s390ldx-tensorflow-gpu-2.7.1.drv' failed with exit code 1;
       last 10 log lines:
       > [14,235 / 20,040] Compiling external/nccl_archive/src/collectives/device/max_i8_all_reduce.cu.cc; 71s local ... (128 actions, 127 running)
       > [15,109 / 20,040] Compiling external/nccl_archive/src/collectives/device/sum_u8_all_reduce.cu.cc; 59s local ... (128 actions, 127 running)
       > [15,856 / 20,040] Compiling tensorflow/compiler/mlir/tensorflow/ir/tf_ops_a_m.cc; 102s local ... (128 actions, 127 running)
       > [16,073 / 20,040] Compiling tensorflow/compiler/mlir/tensorflow/ir/tf_ops.cc; 152s local ... (128 actions, 127 running)
       > ERROR: /build/source/tensorflow/core/data/service/BUILD:266:11: C++ compilation of rule '//tensorflow/core/data/service:dispatcher_client' failed (Exit 1): crosstool_wrapper_driver_is_not_gcc failed: error executing command external/local_config_cuda/crosstool/clang/bin/crosstool_wrapper_driver_is_not_gcc -MD -MF bazel-out/k8-opt/bin/tensorflow/core/data/service/_objs/dispatcher_client/dispatcher_client.pic.d ... (remaining 228 argument(s) skipped)
       > INFO: Elapsed time: 500.288s, Critical Path: 187.26s
       > INFO: 16362 processes: 6877 internal, 9485 local.
       > FAILED: Build did NOT complete successfully
       > FAILED: Build did NOT complete successfully
       >
       For full logs, run 'nix log /nix/store/5jfaiiiz9vx8w6mpwyzsd4x04s390ldx-tensorflow-gpu-2.7.1.drv'.
```
Doesn't look like any of them are related to this PR.
