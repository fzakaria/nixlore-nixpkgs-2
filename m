From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc924: backport Cabal bugfix
Date: Mon, 07 Nov 2022 22:02:14 +0000
Message-ID: <200063.rc1015942721@nixpkgs.nixlore.dev>
In-Reply-To: <200063.patch.3e8cddac52b0@nixpkgs.nixlore.dev>
References: <200063@nixpkgs.nixlore.dev> <200063.patch.3e8cddac52b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200063#discussion_r1015942721
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.2.4.nix b/pkgs/development/compilers/ghc/9.2.4.nix
> @@ -194,6 +194,13 @@ stdenv.mkDerivation (rec {
> [...]
>      })
> +    (fetchpatch {
> +      url = "https://github.com/haskell/cabal/commit/6c796218c92f93c95e94d5ec2d077f6956f68e98.patch";
> +      sha256 = "sha256-yRQ6YmMiwBwiYseC5BsrEtDgFbWvst+maGgDtdD0vAY=";
> +
> +      stripLen = 1;
> +      extraPrefix = "libraries/Cabal/";
> +    })

Could you add a comment about what this patch is for, when it is needed, when you expect we'd be able to remove it, etc?
