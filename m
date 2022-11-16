From: "iteratee" <iteratee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc924: backport Cabal bugfix
Date: Wed, 16 Nov 2022 22:12:47 +0000
Message-ID: <200063.rc1024557774@nixpkgs.nixlore.dev>
In-Reply-To: <200063.rc1024535835@nixpkgs.nixlore.dev>
References: <200063@nixpkgs.nixlore.dev> <200063.rc1024535835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200063#discussion_r1024557774
X-GitHub-Login: iteratee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.2.4.nix b/pkgs/development/compilers/ghc/9.2.4.nix
> @@ -194,6 +194,16 @@ stdenv.mkDerivation (rec {
> [...]
> +    # Setup.hs
> +    # Can be removed if the Cabal library included with ghc backports the linked fix
> +    (fetchpatch {
> +      url = "https://github.com/haskell/cabal/commit/6c796218c92f93c95e94d5ec2d077f6956f68e98.patch";
> +      sha256 = "sha256-yRQ6YmMiwBwiYseC5BsrEtDgFbWvst+maGgDtdD0vAY=";
> +
> +      stripLen = 1;
> +      extraPrefix = "libraries/Cabal/";

Done, Thanks.
