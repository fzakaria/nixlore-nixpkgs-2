From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jax: fix libstdc++ mismatch when built with CUDA
Date: Wed, 12 Apr 2023 21:16:23 +0000
Message-ID: <225661.rc1164662064@nixpkgs.nixlore.dev>
In-Reply-To: <225661.rc1164565466@nixpkgs.nixlore.dev>
References: <225661@nixpkgs.nixlore.dev> <225661.rc1164565466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225661#discussion_r1164662064
X-GitHub-Login: SomeoneSerge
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

Oh, I must have forgot to push the last commit where I actually replaced these with `final`s (as well as dropping `buildPackages` after a suggestion from https://matrix.to/#/#cross-compiling:nixos.org - I was going to leave them out until we have actually tried cross-building any of the cuda packages)
