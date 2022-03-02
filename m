From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell: pkgsStatic fixes
Date: Wed, 02 Mar 2022 00:11:08 +0000
Message-ID: <162374.rc817244174@nixpkgs.nixlore.dev>
In-Reply-To: <162374.rc816942728@nixpkgs.nixlore.dev>
References: <162374@nixpkgs.nixlore.dev> <162374.rc816942728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162374#discussion_r817244174
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -55,7 +55,8 @@ in
>  , changelog ? null
>  , mainProgram ? null
>  , doCoverage ? false
> -, doHaddock ? !(ghc.isHaLVM or false)
> +# See the [HADDOCK_DOCS] note in pkgs/development/compilers/ghc/9.0.2.nix
> +, doHaddock ? !(ghc.isHaLVM or false) && !isCross

Done.
