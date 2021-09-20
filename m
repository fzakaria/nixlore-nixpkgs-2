From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghc: Add `variantSuffix`, fix `musl`+`integer-simple`
Date: Mon, 20 Sep 2021 16:09:02 +0000
Message-ID: <138524.rc712313215@nixpkgs.nixlore.dev>
In-Reply-To: <138524.patch.8ec92c50a5e3@nixpkgs.nixlore.dev>
References: <138524@nixpkgs.nixlore.dev> <138524.patch.8ec92c50a5e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138524#discussion_r712313215
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -77,7 +77,7 @@ in {
>          # aarch64 ghc865Binary gets SEGVs due to haskell#15449 or similar
>          # Musl bindists do not exist for ghc 8.6.5, so we use 8.10.* for them
>          else if stdenv.isAarch64 || stdenv.targetPlatform.isMusl then

You can drop the `aarch64-darwin` condition above, since `stdenv.isAarch64` will also catch that.
