From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell: pkgsStatic fixes
Date: Tue, 01 Mar 2022 16:36:16 +0000
Message-ID: <162374.rc816942728@nixpkgs.nixlore.dev>
In-Reply-To: <162374.patch.87e418c6b31f@nixpkgs.nixlore.dev>
References: <162374@nixpkgs.nixlore.dev> <162374.patch.87e418c6b31f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162374#discussion_r816942728
X-GitHub-Login: sternenseemann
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

I think a better should would be to add an `hasHaddock` or similar passthru arg to `ghc` and use this here. Also this should be a separate change / commit.
