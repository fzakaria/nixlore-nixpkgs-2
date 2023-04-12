From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jax: fix libstdc++ mismatch when built with CUDA
Date: Wed, 12 Apr 2023 22:49:09 +0000
Message-ID: <225661.rc1164736253@nixpkgs.nixlore.dev>
In-Reply-To: <225661.rc1164567384@nixpkgs.nixlore.dev>
References: <225661@nixpkgs.nixlore.dev> <225661.rc1164567384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225661#discussion_r1164736253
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

Yes, it didn't work. I came across something called `lib.extendDerivation`, which `.../stdenv/make-derivation.nix` uses to propagate the passthru. I mimicked that. It worked, it didn't affect any `outPath`s, so I think I'll keep it
