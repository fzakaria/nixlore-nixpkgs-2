From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc865Binary: add powerpc64le bootstrap
Date: Mon, 11 Apr 2022 20:05:45 +0000
Message-ID: <168213.rc847692358@nixpkgs.nixlore.dev>
In-Reply-To: <168213.patch.ed356de32512@nixpkgs.nixlore.dev>
References: <168213@nixpkgs.nixlore.dev> <168213.patch.ed356de32512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168213#discussion_r847692358
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -95,6 +95,8 @@ in {
>          # Musl bindists do not exist for ghc 8.6.5, so we use 8.10.* for them
>          if stdenv.isAarch64 || stdenv.isAarch32 then
>            packages.ghc8107BinaryMinimal
> +        else if stdenv.hostPlatform.isPower64 && stdenv.hostPlatform.isLittleEndian then
> +          packages.ghc865Binary

Could you add a comment for these that there's no upstream bindist available for a bootstrap- suitable GHC version?
