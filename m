From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Unbreak haskellPackages.HTF
Date: Wed, 28 Apr 2021 01:03:42 +0000
Message-ID: <120849.rc621732129@nixpkgs.nixlore.dev>
In-Reply-To: <120849.rc621110878@nixpkgs.nixlore.dev>
References: <120849@nixpkgs.nixlore.dev> <120849.rc621110878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120849#discussion_r621732129
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -284,7 +284,11 @@ self: super: {
>    hsbencher = dontCheck super.hsbencher;
>    hsexif = dontCheck super.hsexif;
>    hspec-server = dontCheck super.hspec-server;
> -  HTF = dontCheck super.HTF;
> +  HTF = overrideCabal super.HTF (orig: {
> +    preBuild = ''
> +      patchShebangs --build scripts

I was thinking they might be able to move to `#!/usr/bin/env bash`, which I guess we wouldn't have to fixup (and would be more portable to other distros)?

But this is no big deal.
