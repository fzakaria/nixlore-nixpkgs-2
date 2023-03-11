From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] torch: passthru cudaCapabilities only when cudaSupport is true
Date: Sat, 11 Mar 2023 23:09:12 +0000
Message-ID: <220609.c1465046424@nixpkgs.nixlore.dev>
In-Reply-To: <220609@nixpkgs.nixlore.dev>
References: <220609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220609#issuecomment-1465046424
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can't run nixpkgs-review rn, but we need to in order to check other potential users of gpuTargetString. Otherwise lgtm

`rg` didn't show any users:

```console
$ rg "gpuTargetString"
pkgs/development/python-modules/torch/default.nix
84:  # Create the gpuTargetString.
85:  gpuTargetString = strings.concatStringsSep ";" (
189:    export TORCH_CUDA_ARCH_LIST="${gpuTargetString}"
196:    export PYTORCH_ROCM_ARCH="${gpuTargetString}"

pkgs/development/libraries/science/math/magma/generic.nix
65:  gpuTargetString = strings.concatStringsSep "," (
106:assert (builtins.match "[^[:space:]]*" gpuTargetString) != null;
138:    "-DGPU_TARGET=${gpuTargetString}"
```
