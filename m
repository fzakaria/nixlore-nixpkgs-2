From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Unbreak haskellPackages.HTF
Date: Tue, 27 Apr 2021 11:17:09 +0000
Message-ID: <120849.rc621110878@nixpkgs.nixlore.dev>
In-Reply-To: <120849.patch.55f5842f1b5a@nixpkgs.nixlore.dev>
References: <120849@nixpkgs.nixlore.dev> <120849.patch.55f5842f1b5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120849#discussion_r621110878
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

Oh, and can you add a comment about why this is needed?  Or why it wasn't needed before?

It would be great if you could report this upstream as well and put a link to the upstream github issue here as a comment.
