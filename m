From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] intel-compute-runtime: 20.34.17727 -> 21.42.21270
Date: Tue, 26 Oct 2021 21:20:51 +0000
Message-ID: <142688.rc736930956@nixpkgs.nixlore.dev>
In-Reply-To: <142688.patch.58482b71b21f@nixpkgs.nixlore.dev>
References: <142688@nixpkgs.nixlore.dev> <142688.patch.58482b71b21f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142688#discussion_r736930956
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencl-clang/default.nix b/pkgs/development/libraries/opencl-clang/default.nix
> @@ -43,14 +44,22 @@ let
>      patchesOut = stdenv.mkDerivation rec {
>        pname = "opencl-clang-patches";
>        inherit (library) version src patches;
> +      # Clang patches assume the root is the llvm root dir
> +      # but clang root in nixpkgs is the clang sub-directory
> +      patchPhase = ''
> +        for filename in patches/clang/*.patch
> +        do

```suggestion
        for filename in patches/clang/*.patch; do
```
