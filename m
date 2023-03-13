From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: fix #220357; use -Xfatbin=-compress-all; prune default cudaCapabilities
Date: Mon, 13 Mar 2023 21:02:26 +0000
Message-ID: <220402.c1466952370@nixpkgs.nixlore.dev>
In-Reply-To: <220402@nixpkgs.nixlore.dev>
References: <220402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220402#issuecomment-1466952370
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failures:
```
$ nix --experimental-features nix-command build --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/sam.ainsworth/.cache/nixpkgs-review/pr-220402/build.nix --max-jobs 32 --cores 48
error: builder for '/nix/store/rzi92yd2ckr8w8migm0xjndrwaf7ybbj-Mathematica_13.2.1_BNDL_LINUX.sh.drv' failed with exit code 1;
       last 8 log lines:
       >
       > ***
       > This nix expression requires that Mathematica_13.2.1_BNDL_LINUX.sh is
       > already part of the store. Find the file on your Mathematica CD
       > and add it to the nix store with nix-store --add-fixed sha256 <FILE>.
       >
       > ***
       >
       For full logs, run 'nix log /nix/store/rzi92yd2ckr8w8migm0xjndrwaf7ybbj-Mathematica_13.2.1_BNDL_LINUX.sh.drv'.
error: builder for '/nix/store/58j9s2fcvpg84p1i6z1l0g55wqgwr1ym-TensorRT-8.4.0.6.Linux.x86_64-gnu.cuda-11.6.cudnn8.3.tar.gz.drv' failed with exit code 1;
       last 10 log lines:
       > download the 8.4.0.6 Linux x86_64 TAR package for CUDA 11.7 from
       > https://developer.nvidia.com/tensorrt.
       >
       > Once you have downloaded the file, add it to the store with the following
       > command, and try building this derivation again.
       >
       > $ nix-store --add-fixed sha256 TensorRT-8.4.0.6.Linux.x86_64-gnu.cuda-11.6.cudnn8.3.tar.gz
       >
       > ***
       >
       For full logs, run 'nix log /nix/store/58j9s2fcvpg84p1i6z1l0g55wqgwr1ym-TensorRT-8.4.0.6.Linux.x86_64-gnu.cuda-11.6.cudnn8.3.tar.gz.drv'.
error: builder for '/nix/store/jn28csn3wzslc1ryjznq1b7rdgl94pil-python3.10-kmapper-2.0.1.drv' failed with exit code 1;
       last 10 log lines:
       >
       >   invalid value encountered in divide
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED test/test_coverer.py::TestCover::test_radius_dist - sklearn.utils._param_validation.InvalidParameterError: The 'feature_range' ...
       > FAILED test/test_mapper.py::TestLens::test_sparse_array - TypeError: np.matrix is not supported. Please convert to a numpy array with...
       > FAILED test/test_mapper.py::TestLens::test_map_sparse - TypeError: np.matrix is not supported. Please convert to a numpy array with...
       > ============ 3 failed, 98 passed, 16 warnings in 164.78s (0:02:44) =============
       > /nix/store/c3f4jdwzn8fm9lp72m91ffw524bakp6v-stdenv-linux/setup: line 1593: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/jn28csn3wzslc1ryjznq1b7rdgl94pil-python3.10-kmapper-2.0.1.drv'.
error: 1 dependencies of derivation '/nix/store/yxwq1zp77qhr2lr8c38qpfcs2681ndz5-mathematica-cuda-13.2.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8qwcznrxwrw0bnq1bwjqypqnmkbgdqrw-cudatoolkit-11.7-tensorrt-8.4.0.6.drv' failed to build
error: 2 dependencies of derivation '/nix/store/wz48992h9gw9xyhpvkycz4iklmp6jyi5-python3.10-tensorrt-8.4.0.6.drv' failed to build
error: 2 dependencies of derivation '/nix/store/jzav6488djr5zkz39xz64v86nkms1146-python3.11-tensorrt-8.4.0.6.drv' failed to build
error: builder for '/nix/store/m6fvh2bb6m72hswaszaqaay2m8d1qlv0-tensorflow-2.11.0.drv' failed with exit code 137;
       last 10 log lines:
       > [2,295 / 5,696] Compiling tensorflow/core/kernels/scatter_op.cc; 366s local ... (48 actions, 33 running)
       > [2,477 / 5,696] Compiling tensorflow/compiler/xla/service/hlo_evaluator.cc; 177s local ... (48 actions, 33 running)
       > [2,825 / 5,697] Compiling stablehlo/dialect/StablehloOps.cpp; 384s local ... (48 actions, 33 running)
       > [3,152 / 5,697] Compiling tensorflow/compiler/mlir/tensorflow/ir/tf_ops.cc; 248s local ... (48 actions, 33 running)
       > [3,612 / 5,697] Compiling tensorflow/compiler/mlir/tensorflow/ir/tf_ops_a_m.cc; 585s local ... (47 actions, 32 running)
       > [3,889 / 5,697] Compiling tensorflow/compiler/mlir/tensorflow/ir/tf_ops_n_z.cc; 400s local ... (48 actions, 33 running)
       > [4,164 / 5,723] Compiling tensorflow/compiler/mlir/tensorflow/ir/tf_ops_n_z.cc; 935s local ... (48 actions, 32 running)
       > [4,546 / 5,723] Compiling tensorflow/compiler/mlir/tensorflow/ir/tf_ops_n_z.cc; 1545s local ... (48 actions, 33 running)
       > [4,767 / 5,723] Compiling tensorflow/core/kernels/segment_reduction_ops_impl_5.cc; 305s local ... (48 actions, 33 running)
       > /nix/store/c3f4jdwzn8fm9lp72m91ffw524bakp6v-stdenv-linux/setup: line 1637:  6042 Killed                  BAZEL_USE_CPP_ONLY_TOOLCHAIN=1 USER=homeless-shelter bazel --batch --output_base="$bazelOut" --output_user_root="$bazelUserRoot" build --curses=no -j $NIX_BUILD_CORES "${copts[@]}" "${host_copts[@]}" "${linkopts[@]}" "${host_linkopts[@]}" $bazelFlags --config=opt //tensorflow/tools/pip_package:build_pip_package //tensorflow/tools/lib_package:libtensorflow
       For full logs, run 'nix log /nix/store/m6fvh2bb6m72hswaszaqaay2m8d1qlv0-tensorflow-2.11.0.drv'.
error: 1 dependencies of derivation '/nix/store/5brdrq9jm1mcq0lp2s33cq13mzhx0i5z-check-pkg-config-tensorflow.drv' failed to build
error: 1 dependencies of derivation '/nix/store/15bfk4hdm226f2xq9z7dpk8smq3jc2yp-python3.10-tensorflow-2.11.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/n2ycg220lr6xrwg20494xr3pnklp0qji-tensorflow-0.2.0.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cr5rkg91vhhbvfq7j96pvld65inh993w-python3-3.10.10-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qdai4mmx298vja7vp7mmmp13j5r2wzrz-python3.10-baselines-0.1.6.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ja46b8i1pdphzh9hbvjnrz3z1sds3c06-python3.10-edward-1.3.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/x0fxdc2q0hm7ba25kjp98mdzv32ar1rc-python3.10-flax-0.6.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1lcfh0bk3ywb0rbxv680saylmllp3qqh-python3.10-gpt-2-simple-0.8.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b9bmsswblxd4xvvxm3qgchxgfadwx0bm-python3.10-n3fit-4.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9brizfjxal7w6pcrjhyxnl0akglhhqxi-python3.10-pot-0.8.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/r2hz6qf0jn7c8c9a4g9lmd1pwrqnjngb-python3.10-pymanopt-2.0.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pa4c7r71y3h0gi6n4d4y1wg43jf1y2w7-python3.10-tensorflow-datasets-4.8.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0kznpfx3rz7mk1j11ki27v87l9xjb5i8-python3.10-tflearn-0.5.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3cqisd0bycgfrqw2d5pj7kk1bp1r6wlj-python3.10-umap-learn-0.5.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pdsv1q3j1wk9jwbhr2kvac9qs5zv9nfs-tensorflow-core-ops-0.2.0.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8c7lz80nm5ajahvhrd5sdsarnxwqbg4m-tensorflow_probability-0.19.0-py2.py3-none-any.whl.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2sf54wc7diaq6h6fb67xqbvkw9d9lc6z-tts-0.11.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/r9z0gvk72psb00f3b9gx4ic968rszzx9-gpt2tc-2021-04-24.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fkp1nskr88gc6v1c8hz2wbjzlwp60wvw-python3.10-dalle-mini-0.1.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5qg7z696rz5vg8abj00n8azcqv3kznp4-python3.10-dm-sonnet-2.0.0.drv' failed to build
error: 2 dependencies of derivation '/nix/store/kalrg805wfgls42zk0nd8ckd1p956jaq-python3.10-scikit-tda-1.0.0.drv' failed to build
error: 2 dependencies of derivation '/nix/store/i2nbgjiipbsvvv069nfbrdnajs82zagz-python3.10-tensorflow_probability-0.19.0.drv' failed to build
error: 2 dependencies of derivation '/nix/store/k95lrj979nl8bnsziisin9c4giy621hq-python3.10-treex-0.6.11.drv' failed to build
error: 1 dependencies of derivation '/nix/store/y611hlmpzw2x39q9y228ai0r3lrs8awn-python3.10-vqgan-jax-unstable-2022-04-20.drv' failed to build
error: 2 dependencies of derivation '/nix/store/9pd0kggrmmab5nnr4zc305xgrsc6wq7n-tensorflow-ops-0.2.0.1.drv' failed to build
error: 2 dependencies of derivation '/nix/store/r7qxmw8nv1al2sliwihd5mv16rkmbrkk-python3.10-elegy-0.8.6.drv' failed to build
error: 2 dependencies of derivation '/nix/store/v82gbxmp3cifas6aqmfjk7w2kgnzv1sd-python3.10-trfl-1.2.0.drv' failed to build
error: 3 dependencies of derivation '/nix/store/l53kmviqsnw4am2sy1g01w9rgcxdkaxa-tensorflow-logging-0.2.0.1.drv' failed to build
error: 31 dependencies of derivation '/nix/store/sq60pbvf1js7a6r2b40dwjvxibkya0wx-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gm0i6dqg89v35wayvbsxnzcnn2gli3rw-review-shell.drv' failed to build
```
look reasonable to me. `python310Packages.tensorflow ` was OOM killed but everything else is fine. `python310Packages.tensorflowWithCuda` built fine.
