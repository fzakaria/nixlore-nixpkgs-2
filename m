From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: add CUDA support
Date: Wed, 25 Oct 2023 02:34:12 +0000
Message-ID: <260745.rc1371069032@nixpkgs.nixlore.dev>
In-Reply-To: <260745.rc1370915817@nixpkgs.nixlore.dev>
References: <260745@nixpkgs.nixlore.dev> <260745.rc1370915817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260745#discussion_r1371069032
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -152,9 +205,19 @@ stdenv.mkDerivation rec {
>      "-Donnxruntime_USE_FULL_PROTOBUF=OFF"
>    ] ++ lib.optionals pythonSupport [
>      "-Donnxruntime_ENABLE_PYTHON=ON"
> +  ] ++ lib.optionals cudaSupport [
> +    "-DFETCHCONTENT_SOURCE_DIR_CUTLASS=${cutlass}"
> +    "-Donnxruntime_USE_CUDA=ON"
> +    "-Donnxruntime_CUDNN_HOME=${cuda-redist}"

`"-Donnxruntime_CUDNN_HOME=${cudaPackages.cudnn}"` also works on my cumpoter
