From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: add CUDA support
Date: Mon, 22 Jan 2024 23:05:50 +0000
Message-ID: <260745.rc1462529696@nixpkgs.nixlore.dev>
In-Reply-To: <260745.patch.5902d04c3890@nixpkgs.nixlore.dev>
References: <260745@nixpkgs.nixlore.dev> <260745.patch.5902d04c3890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260745#discussion_r1462529696
X-GitHub-Login: SomeoneSerge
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

This may now be referring to a different stdenv than the one used for the build. I don't know of a good solution for this, but here's what I tried before: https://github.com/NixOS/nixpkgs/blob/5d4dd2a3645c048ead9b28a761e7e9d7644c078c/pkgs/development/libraries/opencv/4.x.nix#L90-L93
