From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jax: fix libstdc++ mismatch when built with CUDA
Date: Wed, 12 Apr 2023 22:46:12 +0000
Message-ID: <225661.rc1164733813@nixpkgs.nixlore.dev>
In-Reply-To: <225661.rc1164567384@nixpkgs.nixlore.dev>
References: <225661@nixpkgs.nixlore.dev> <225661.rc1164567384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225661#discussion_r1164733813
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/stdenv.nix b/pkgs/development/compilers/cudatoolkit/stdenv.nix
> @@ -1,17 +1,27 @@
> [...]
> +      # the same stdenv that the rest of nixpkgs uses.
> +      # We currently do not try to support anything other than gcc and linux.
> +      libcxx = nixpkgsCompatibleLibstdcxx;
> +    };
> +  cudaStdenv = overrideCC stdenv cc;
> +in
> +cudaStdenv // {
> +  inherit nixpkgsCompatibleLibstdcxx;

I think `passthru = ...` won't work with `overrideDerivation` as intended (IIRC passthru is a `mkDerivation` concept; `overrideDerivation` hooks in at the layer below, at the level of `drvAttrs`).

I wouldn't worry about it too much; it sounds like this isn't intended to be a long-term solution.
