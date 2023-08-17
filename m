From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskell.compiler.ghc*: fix cross-built native GHC
Date: Thu, 17 Aug 2023 03:53:18 +0000
Message-ID: <243619.rc1296646956@nixpkgs.nixlore.dev>
In-Reply-To: <243619.rc1288342186@nixpkgs.nixlore.dev>
References: <243619@nixpkgs.nixlore.dev> <243619.rc1288342186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243619#discussion_r1296646956
X-GitHub-Login: ghost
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

> Ideally, I think we'd want a way of recursively checking that the entire closure supports the build platform and isn't marked broken

You can't do that in nixpkgs.  This is the PR which adds that capability:

- https://github.com/NixOS/nixpkgs/pull/245322
