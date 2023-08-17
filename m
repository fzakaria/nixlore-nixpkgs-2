From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskell.compiler.ghc*: fix cross-built native GHC
Date: Thu, 17 Aug 2023 03:54:33 +0000
Message-ID: <243619.rc1296647429@nixpkgs.nixlore.dev>
In-Reply-To: <243619.patch.640b562659af@nixpkgs.nixlore.dev>
References: <243619@nixpkgs.nixlore.dev> <243619.patch.640b562659af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243619#discussion_r1296647429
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

```suggestion
    hydraPlatforms = lib.platforms.all;
```

As long as this is being changed, let's switch to the non-deprecated form...
