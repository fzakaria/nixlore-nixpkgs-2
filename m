From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: add CUDA support
Date: Thu, 12 Oct 2023 19:19:03 +0000
Message-ID: <260745.rc1357295559@nixpkgs.nixlore.dev>
In-Reply-To: <260745.patch.5902d04c3890@nixpkgs.nixlore.dev>
References: <260745@nixpkgs.nixlore.dev> <260745.patch.5902d04c3890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260745#discussion_r1357295559
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -152,10 +172,22 @@ stdenv.mkDerivation rec {
>      "-Donnxruntime_USE_FULL_PROTOBUF=OFF"
>    ] ++ lib.optionals pythonSupport [
>      "-Donnxruntime_ENABLE_PYTHON=ON"
> +  ] ++ lib.optionals cudaSupport [
> +    "-Donnxruntime_USE_CUDA=ON"
> +    "-Donnxruntime_CUDNN_HOME=${cudaPackages.cudnn}"
> +    "-DCMAKE_CUDA_ARCHITECTURES=75"

`cudaPackages.cudaFlags.cudaCapabilities` is what you're looking for here. Check out [the magma derivation](https://github.com/NixOS/nixpkgs/blob/d48c7318283b64de6a41b2c68e28fc292a755ca0/pkgs/development/libraries/science/math/magma/generic.nix#L19C21-L19C61) for an example.
