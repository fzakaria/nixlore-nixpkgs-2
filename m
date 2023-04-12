From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jax: fix libstdc++ mismatch when built with CUDA
Date: Wed, 12 Apr 2023 21:31:28 +0000
Message-ID: <225661.rc1164673264@nixpkgs.nixlore.dev>
In-Reply-To: <225661.rc1163347824@nixpkgs.nixlore.dev>
References: <225661@nixpkgs.nixlore.dev> <225661.rc1163347824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225661#discussion_r1164673264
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

In practice, I don't know of any attempts of cross-compiling CUDA packages in nixpkgs. Personally, I haven't even a reason to try until we'd addressed https://github.com/NixOS/nixpkgs/issues/225915
