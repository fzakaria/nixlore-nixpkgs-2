From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.catboost: 1.0.5 -> 1.2.2; build with cmake
Date: Thu, 28 Sep 2023 19:04:29 +0000
Message-ID: <235226.rc1340563307@nixpkgs.nixlore.dev>
In-Reply-To: <235226.rc1326334240@nixpkgs.nixlore.dev>
References: <235226@nixpkgs.nixlore.dev> <235226.rc1326334240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235226#discussion_r1340563307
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

Seeing how moving `cuda_*` to `*[bB]uildInputs` has worked, and how the build logs seem to mention FindCUDAToolkit.cmake: https://gist.github.com/SomeoneSerge/395dfc734cc220aae928cd9d501acabd#file-gistfile0-txt-L52

...I think it should be possible to control the target cuda architectures by setting https://cmake.org/cmake/help/latest/variable/CMAKE_CUDA_ARCHITECTURES.html, unless upstream overrides the variable. The configurable way to choose capabilities at the moment would be to use `cudaPackages.cudaFlags`, which respect `config.cudaCapabilities` (and whatever they might get replaced with later). Examples:
https://github.com/NixOS/nixpkgs/blob/b5213d5b0f6bda0fe098ff98890599ff63dfdd5f/pkgs/development/libraries/science/math/faiss/default.nix#L103
https://github.com/NixOS/nixpkgs/blob/b5213d5b0f6bda0fe098ff98890599ff63dfdd5f/pkgs/development/libraries/science/math/magma/generic.nix#L78-L81
