From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc*: Use 8.10.7 bindist for bootstrapping.
Date: Thu, 23 Sep 2021 17:56:15 +0000
Message-ID: <139176.rc715029079@nixpkgs.nixlore.dev>
In-Reply-To: <139176.rc714871291@nixpkgs.nixlore.dev>
References: <139176@nixpkgs.nixlore.dev> <139176.rc714871291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139176#discussion_r715029079
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -71,29 +71,27 @@ in {
> [...]
> -          packages.ghc8107BinaryMinimal
> +      bootPkgs =
>          # aarch64 ghc865Binary gets SEGVs due to haskell#15449 or similar
> +        # the oldest ghc with aarch64-darwin support is 8.10.5
>          # Musl bindists do not exist for ghc 8.6.5, so we use 8.10.* for them
> -        else if stdenv.isAarch64 || stdenv.targetPlatform.isMusl then
> -          packages.ghc8102BinaryMinimal
> +        if stdenv.isAarch64 || stdenv.targetPlatform.isMusl then

Yes, I think I did that wrong in https://github.com/NixOS/nixpkgs/commit/8b15fccf8ae1dfb0c9404e46b9b008d15f6a372d

I wasn't sure of it back at the time: https://github.com/NixOS/nixpkgs/pull/129289#issue-936602440

> ###### Extra review needed for
>
> * My usage of `buildPlatform`, `targetPlatform` etc.
