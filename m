From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tensorflow: 2.10.0 -> 2.10.1, tensorflow-bin: 2.9.1 -> 2.9.3
Date: Sun, 27 Nov 2022 22:09:01 +0000
Message-ID: <201997.c1328351755@nixpkgs.nixlore.dev>
In-Reply-To: <201997@nixpkgs.nixlore.dev>
References: <201997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201997#issuecomment-1328351755
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another option to explore for darwin is bringing up the -bin variant to the same version and see if it can be directly substituted on darwin until someone can properly fix it.

I agree. The build takes anyway very long. At least on aarch64-darwin. Do you know a way to get the hydra build time of the linux-derivation? E.g does the build on linux take hours as well?

Besides that, I have partly good news: On my aarch64-darwin machine the build step succeeded and then failed in the install step, again with:
```console
[29,100 / 29,186] [Prepa] Writing file tensorflow/core/grappler/utils/libgraph_view.a-2.params [for host]
INFO: Elapsed time: 30107.004s, Critical Path: 163.28s
INFO: 30160 processes: 12587 internal, 17573 processwrapper-sandbox.
INFO: Build completed successfully, 30160 total actions
INFO: Build completed successfully, 30160 total actions
buildPhase completed in 8 hours 21 minutes 49 seconds
installing
/nix/store/ighsliclnmlsw1c1nyh8y89i3jc0lqrh-stdenv-darwin/setup: bazel-bin/tensorflow/tools/pip_package/build_pip_package: /usr/bin/env: bad interpreter: Operation not permitted
note: keeping build directory '/private/tmp/nix-build-tensorflow-2.10.1.drv-7'
error: builder for '/nix/store/nsbj7p5py66fc07f1qlgjjmvy4a6zyg7-tensorflow-2.10.1.drv' failed with exit code 126;
       last 10 log lines:
       > [23,624 / 24,557] Compiling tensorflow/core/kernels/pad_op.cc [for host]; 12s processwrapper-sandbox
       > [26,001 / 26,487] Compiling tensorflow/core/kernels/resource_variable_ops.cc [for host]; 11s processwrapper-sandbox
       > [29,100 / 29,186] [Prepa] Writing file tensorflow/core/grappler/utils/libgraph_view.a-2.params [for host]
       > INFO: Elapsed time: 30107.004s, Critical Path: 163.28s
       > INFO: 30160 processes: 12587 internal, 17573 processwrapper-sandbox.
       > INFO: Build completed successfully, 30160 total actions
       > INFO: Build completed successfully, 30160 total actions
       > buildPhase completed in 8 hours 21 minutes 49 seconds
       > installing
       > /nix/store/ighsliclnmlsw1c1nyh8y89i3jc0lqrh-stdenv-darwin/setup: bazel-bin/tensorflow/tools/pip_package/build_pip_package: /usr/bin/env: bad interpreter: Operation not permitted
```

So instead of patching them manually, I know test with
```nix
postPatch = ''
  ...
  patchShebangs .
  ...
'';
```

Maybe that will help. In 8-9 hours we will know more.
