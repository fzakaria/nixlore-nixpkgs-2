From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: add CUDA support
Date: Sat, 20 Jan 2024 13:53:38 +0000
Message-ID: <260745.c1902099171@nixpkgs.nixlore.dev>
In-Reply-To: <260745@nixpkgs.nixlore.dev>
References: <260745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260745#issuecomment-1902099171
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pre-rebase builds fine, post-rebase I'm hitting this error:

```
λ nix-build --arg config '{ cudaSupport = true; allowUnfree = true; }' -A onnxruntime --show-trace
error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'onnxruntime-1.15.1'
         whose name attribute is located at /home/autrimpo/src/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:352:7

       … while evaluating attribute 'nativeBuildInputs' of derivation 'onnxruntime-1.15.1'

         at /home/autrimpo/src/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:396:7:

          395|       depsBuildBuild              = elemAt (elemAt dependencies 0) 0;
          396|       nativeBuildInputs           = elemAt (elemAt dependencies 0) 1;
             |       ^
          397|       depsBuildTarget             = elemAt (elemAt dependencies 0) 2;

       … while evaluating derivation 'cuda_nvcc-12.2.140'
         whose name attribute is located at /home/autrimpo/src/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:352:7

       … while evaluating attribute 'postPatch' of derivation 'cuda_nvcc-12.2.140'

         at /home/autrimpo/src/nixpkgs/pkgs/development/cuda-modules/cuda/overrides.nix:134:7:

          133|
          134|       postPatch =
             |       ^
          135|         (oldAttrs.postPatch or "")

       error: necessary to fix CI
  ```

Any ideas what causes it?
