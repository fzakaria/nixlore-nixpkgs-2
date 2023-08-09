From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskell.compiler.ghc*: fix cross-built native GHC
Date: Wed, 09 Aug 2023 11:28:37 +0000
Message-ID: <243619.rc1288342186@nixpkgs.nixlore.dev>
In-Reply-To: <243619.patch.640b562659af@nixpkgs.nixlore.dev>
References: <243619@nixpkgs.nixlore.dev> <243619.patch.640b562659af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243619#discussion_r1288342186
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.7.nix b/pkgs/development/compilers/ghc/8.10.7.nix
> @@ -400,7 +432,8 @@ stdenv.mkDerivation (rec {
>        guibou
>      ] ++ lib.teams.haskell.members;
>      timeout = 24 * 3600;
> -    inherit (ghc.meta) license platforms;
> +    platforms = lib.platforms.all;

This change is right, but means we need to find a new mechanism to implement this: https://github.com/NixOS/nixpkgs/pull/240348. Not sure how that should look tbh, there is not a lot of prior art on detecting if something can be boostrapped in nixpkgs…
