From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.catboost: 1.0.5 -> 1.2.2; build with cmake
Date: Tue, 03 Oct 2023 11:03:17 +0000
Message-ID: <235226.rc1343920083@nixpkgs.nixlore.dev>
In-Reply-To: <235226.rc1326334240@nixpkgs.nixlore.dev>
References: <235226@nixpkgs.nixlore.dev> <235226.rc1326334240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235226#discussion_r1343920083
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/catboost/default.nix b/pkgs/development/libraries/catboost/default.nix
> @@ -0,0 +1,135 @@
> [...]
> +      --replace "\''${YASM_BIN}" "${yasm}/bin/yasm"
> +
> +    shopt -s globstar
> +    for cmakelists in **/CMakeLists.*; do
> +      sed -i "s/OpenSSL::OpenSSL/OpenSSL::SSL/g" $cmakelists
> +      ${lib.optionalString (lib.versionOlder cudaVersion "11.8") ''
> +        sed -i 's/-gencode=arch=compute_89,code=sm_89//g' $cmakelists
> +        sed -i 's/-gencode=arch=compute_90,code=sm_90//g' $cmakelists

I just tested this in https://github.com/SomeoneSerge/nixpkgs/pull/8/commits/9780f86c4a3938c166959895cad8cdb2b3104fde and it doesn't work because upstream passes some ad hoc flags instead of using `CMAKE_CUDA_ARCHITECTURES`:

https://github.com/catboost/catboost/blob/ad3934317eb5357781e2389f1c24582c01f738ca/catboost/cuda/ctrs/CMakeLists.linux-x86_64-cuda.txt#L34-L56 https://github.com/catboost/catboost/blob/ad3934317eb5357781e2389f1c24582c01f738ca/cmake/cuda.cmake#L163-L165

I think we should contact upstream about changing that
