From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Unbreak haskellPackages.HTF
Date: Tue, 27 Apr 2021 12:48:01 +0000
Message-ID: <120849.rc621174620@nixpkgs.nixlore.dev>
In-Reply-To: <120849.rc621110878@nixpkgs.nixlore.dev>
References: <120849@nixpkgs.nixlore.dev> <120849.rc621110878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120849#discussion_r621174620
X-GitHub-Login: shlevy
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

Added a comment.

There's not really a bug upstream. They use bash scripts, we just need to fixup for the sandbox. /bin/sh wouldn't be appropriate since they use bash features.
