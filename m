From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensubdiv: Fix flaky build with CUDA and high parallelism
Date: Sat, 11 Nov 2023 15:28:48 +0000
Message-ID: <249640.rc1390242873@nixpkgs.nixlore.dev>
In-Reply-To: <249640.patch.5d9e3ac039b2@nixpkgs.nixlore.dev>
References: <249640@nixpkgs.nixlore.dev> <249640.patch.5d9e3ac039b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249640#discussion_r1390242873
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opensubdiv/default.nix b/pkgs/development/libraries/opensubdiv/default.nix
> @@ -47,6 +47,10 @@ stdenv.mkDerivation rec {
>        "-DNO_OPENCL=1"
>      ];
> 
> +  preBuild = let maxBuildCores = 16; in lib.optionalString cudaSupport ''
> +    NIX_BUILD_CORES=$(( NIX_BUILD_CORES < ${toString maxBuildCores} ? NIX_BUILD_CORES : ${toString maxBuildCores} ))

```suggestion
    # https://github.com/PixarAnimationStudios/OpenSubdiv/issues/1313
    NIX_BUILD_CORES=$(( NIX_BUILD_CORES < ${toString maxBuildCores} ? NIX_BUILD_CORES : ${toString maxBuildCores} ))
```
