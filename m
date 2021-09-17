From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc901.haskell-language-server: Fix build
Date: Fri, 17 Sep 2021 14:28:41 +0000
Message-ID: <138271.rc711106522@nixpkgs.nixlore.dev>
In-Reply-To: <138271.patch.d71129e1af35@nixpkgs.nixlore.dev>
References: <138271@nixpkgs.nixlore.dev> <138271.patch.d71129e1af35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138271#discussion_r711106522
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
> @@ -303,9 +303,7 @@ let
>        Cabal_3_6_1_0 = with compilerNames; [ ghc884 ghc8107 ghc901 ghc921 ];
>        cabal2nix-unstable = all;
>        funcmp = all;
> -      # Doesn't currently work on ghc-9.0:
> -      # https://github.com/haskell/haskell-language-server/issues/297
> -      haskell-language-server = with compilerNames; [ ghc884 ghc8107 ];
> +      haskell-language-server = with compilerNames; [ ghc884 ghc8107 ghc901 ];

`all` doesn't include `ghc921` atm and won't anytime soon probably because basically nothing works.

```suggestion
      haskell-language-server = all;
```
