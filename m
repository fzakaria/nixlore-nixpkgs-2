From: "aaronmondal" <aaronmondal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jax: fix libstdc++ mismatch when built with CUDA
Date: Wed, 12 Apr 2023 12:33:02 +0000
Message-ID: <225661.rc1164068443@nixpkgs.nixlore.dev>
In-Reply-To: <225661.rc1163347824@nixpkgs.nixlore.dev>
References: <225661@nixpkgs.nixlore.dev> <225661.rc1163347824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225661#discussion_r1164068443
X-GitHub-Login: aaronmondal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/extension.nix b/pkgs/development/compilers/cudatoolkit/extension.nix
> @@ -18,8 +18,8 @@ final: prev: let
>    # E.g. for cudaPackages_11_8 we use gcc11 with gcc12's libstdc++
>    # Cf. https://github.com/NixOS/nixpkgs/pull/218265 for context
>    backendStdenv = final.callPackage ./stdenv.nix {
> -    nixpkgsStdenv = prev.pkgs.stdenv;
> -    nvccCompatibleStdenv = prev.pkgs.buildPackages."${finalVersion.gcc}Stdenv";
> +    nixpkgsCompatibleLibstdcxx = prev.pkgs.buildPackages.gcc.cc.lib; # Or is it targetPackages?

IMO the way that crosscompilation works in nix doesn't fit modern projects anymore. I think the autotools-based approach comes from a time where there wasn't really remote execution, platforms/config split, offloading etc. This is why e.g. Bazel and Buck use a different model that makes it easier to transition between toolchains:

- https://buck2.build/docs/concepts/concept_map/
- https://bazel.build/extending/platforms

Seems like my concerns raised in https://github.com/NixOS/nixpkgs/issues/225074 weren't too far off after all 😅
