From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: add CUDA support
Date: Sun, 28 Jan 2024 13:08:13 +0000
Message-ID: <260745.rc1468853050@nixpkgs.nixlore.dev>
In-Reply-To: <260745.rc1462529696@nixpkgs.nixlore.dev>
References: <260745@nixpkgs.nixlore.dev> <260745.rc1462529696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260745#discussion_r1468853050
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -150,8 +193,14 @@ stdenv.mkDerivation rec {
> [...]
>      "-Donnxruntime_ENABLE_PYTHON=ON"
> +  ] ++ lib.optionals cudaSupport [
> +    "-DFETCHCONTENT_SOURCE_DIR_CUTLASS=${cutlass}"
> +    "-Donnxruntime_CUDNN_HOME=${cudaPackages.cudnn}"
> +    "-DCMAKE_CUDA_ARCHITECTURES=${cudaArchitecturesString}"
>    ];
>  
>    env = lib.optionalAttrs stdenv.cc.isClang {

I see. Replaced all the uses of stdenv in this way.
