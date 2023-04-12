From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jax: fix libstdc++ mismatch when built with CUDA
Date: Wed, 12 Apr 2023 22:16:15 +0000
Message-ID: <225661.rc1164706755@nixpkgs.nixlore.dev>
In-Reply-To: <225661.rc1164567384@nixpkgs.nixlore.dev>
References: <225661@nixpkgs.nixlore.dev> <225661.rc1164567384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225661#discussion_r1164706755
X-GitHub-Login: SomeoneSerge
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

Looking at `nix eval nixpkgs#stdenv.override<TAB>` autocompletion, it does have an `overrideDerivation`. I'll try to remember what that one does and see if I can use it instead
