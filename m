From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jax: fix libstdc++ mismatch when built with CUDA
Date: Wed, 12 Apr 2023 19:40:04 +0000
Message-ID: <225661.rc1164564576@nixpkgs.nixlore.dev>
In-Reply-To: <225661.patch.ad0606288bde@nixpkgs.nixlore.dev>
References: <225661@nixpkgs.nixlore.dev> <225661.patch.ad0606288bde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225661#discussion_r1164564576
X-GitHub-Login: rrbutani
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
> +    nvccCompatibleCC = prev.pkgs.buildPackages."${finalVersion.gcc}".cc;

I believe `buildPackages` is correct here, in both cases.

For `nvccCompatibleCC`: we want a copy of the compiler that runs on our build platform. I.e. it should come from a stage where `hostPlatform` is equal to our package's `buildPlatform` and where `targetPlatform` is equal to our package's `hostPlatform`; aka `buildPackages`.

`nixpkgsCompatibleLibstdcxx` is a little weirder; normally we grab libraries that will run on a package's `hostPlatform` from the current stage (aka `pkgsHostTarget`) but because `libstdc++` comes from `gcc` which is a compiler, the `libstdc++` that's produced actually is built for use on the `gcc` package's _`targetPlatform`_. So `buildPackages` here is correct.
