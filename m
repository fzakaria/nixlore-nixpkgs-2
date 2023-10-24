From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: add CUDA support
Date: Tue, 24 Oct 2023 23:09:32 +0000
Message-ID: <260745.rc1370915817@nixpkgs.nixlore.dev>
In-Reply-To: <260745.patch.5902d04c3890@nixpkgs.nixlore.dev>
References: <260745@nixpkgs.nixlore.dev> <260745.patch.5902d04c3890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260745#discussion_r1370915817
X-GitHub-Login: SomeoneSerge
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

`cudaPackages.cudnn`

> The original commit sets onnxruntime_CUDNN_HOME to ${cudaPackages.cudnn}, currently it's {cuda-redist}. Either of those should be sufficient, yes?

cudnn and cudatoolkit are separate projects at least at the cmake level; if it should happen upstream build scripts ask for cudnn and cuda to be in the same directory, we must check if there's a way to alter such behaviour
