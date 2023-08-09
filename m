From: "AlexandreTunstall" <AlexandreTunstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskell.compiler.ghc*: fix cross-built native GHC
Date: Wed, 09 Aug 2023 18:50:38 +0000
Message-ID: <243619.rc1289056629@nixpkgs.nixlore.dev>
In-Reply-To: <243619.rc1288287050@nixpkgs.nixlore.dev>
References: <243619@nixpkgs.nixlore.dev> <243619.rc1288287050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243619#discussion_r1289056629
X-GitHub-Login: AlexandreTunstall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.7.nix b/pkgs/development/compilers/ghc/8.10.7.nix
> @@ -250,6 +251,9 @@ stdenv.mkDerivation (rec {
>  
>    postPatch = "patchShebangs .";
>  
> +  # GHC is unable to build a cross-compiler without this set.

Unfortunately I have no idea myself.

I figured out it was needed by diffing the environment variables between `stdenv.mkDerivation` and `pkgsBuildTarget.stdenv.mkDerivation` (IIRC).
