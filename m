From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudnn: init cudnn_8_3 at 8.3.0
Date: Mon, 14 Feb 2022 23:13:48 +0000
Message-ID: <158218.c1039668576@nixpkgs.nixlore.dev>
In-Reply-To: <158218@nixpkgs.nixlore.dev>
References: <158218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158218#issuecomment-1039668576
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cudnn_cudatoolkit_11`, `cudnn_cudatoolkit_11_0`, `katagoWithCuda`, `python310Packages.cupy`, and `python39Packages.cupy` all `nix-build` just fine. Not sure why they aren't working in nixpkgs-review (cc @Mic92).

But `python39Packages.tensorflowWithCuda` fails with
```
[18,129 / 22,090] Compiling tensorflow/compiler/xla/service/cpu/runtime_matmul.cc; 91s local ... (192 actions, 191 running)
ERROR: /build/source/tensorflow/compiler/tf2xla/BUILD:1111:11: Linking of rule '//tensorflow/compiler/tf2xla:side_effect_util' failed (Exit 1): ar failed: error executing command /nix/store/bp3qyx8ff4j0g8fzl9q7vvcgww22cr27-gcc-wrapper-9.3.0-merged/bin/ar @bazel-out/k8-opt/bin/tensorflow/compiler/tf2xla/libside_effect_util.pic.a-2.params
INFO: Elapsed time: 338.453s, Critical Path: 138.86s
INFO: 18524 processes: 7719 internal, 10805 local.
FAILED: Build did NOT complete successfully
```
cc maintainers @jyp @abbradar any idea what could be going on here?
