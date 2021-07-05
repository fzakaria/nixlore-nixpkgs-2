From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Fix GHC not building with musl
Date: Mon, 05 Jul 2021 14:32:02 +0000
Message-ID: <129289.rc663975535@nixpkgs.nixlore.dev>
In-Reply-To: <129289.rc663970655@nixpkgs.nixlore.dev>
References: <129289@nixpkgs.nixlore.dev> <129289.rc663970655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129289#discussion_r663975535
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -57,7 +57,8 @@ in {
> [...]
>      ghc884 = callPackage ../development/compilers/ghc/8.8.4.nix {
>        # aarch64 ghc865Binary gets SEGVs due to haskell#15449 or similar
> -      bootPkgs = if stdenv.isAarch64 then
> +      # Musl bindists do not exist for ghc 8.6.5, so we use 8.10.* for them
> +      bootPkgs = if stdenv.isAarch64 || stdenv.targetPlatform.isMusl then
>            packages.ghc8102BinaryMinimal
>          else
>            packages.ghc865Binary;

Sounds good to me, if we don't use GH 8.6.5 we probably should drop it as well since it would be quite behind 8.10.2 in terms of quality after this PR.
