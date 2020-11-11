From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell: Add hoogle option to developPackage
Date: Wed, 11 Nov 2020 03:04:09 +0000
Message-ID: <103061.rc521064529@nixpkgs.nixlore.dev>
In-Reply-To: <103061.rc520621510@nixpkgs.nixlore.dev>
References: <103061@nixpkgs.nixlore.dev> <103061.rc520621510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103061#discussion_r521064529
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
> @@ -221,26 +221,34 @@ in package-set { inherit pkgs stdenv callPackage; } self // {
> [...]
> -        .callCabal2nix name root {};
> +      , returnShellEnv ? pkgs.lib.inNixShell
> +      , withHoogle ? returnShellEnv }:
> +      let
> +        hoogleOverrides = self: super:
> +          pkgs.lib.optionalAttrs withHoogle {
> +            ghc = super.ghc // { withPackages = super.ghc.withHoogle; };
> +            ghcWithPackages = self.ghc.withPackages;

I actually wrote this years ago and I'm a little sure that it was necessary then. Nevertheless I discovered envFunc today and this is gone :)
