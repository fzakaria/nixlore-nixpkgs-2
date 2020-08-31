From: "jappeace" <jappeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cut-the-crap: Depend on c2hs
Date: Mon, 31 Aug 2020 18:22:45 +0000
Message-ID: <96681.rc480306687@nixpkgs.nixlore.dev>
In-Reply-To: <96681.rc479836333@nixpkgs.nixlore.dev>
References: <96681@nixpkgs.nixlore.dev> <96681.rc479836333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96681#discussion_r480306687
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -722,6 +722,7 @@ self: super: builtins.intersectAttrs super {
>    cut-the-crap =
>      let path = pkgs.stdenv.lib.makeBinPath [ pkgs.ffmpeg_3 ];
>      in overrideCabal (addBuildTool super.cut-the-crap pkgs.makeWrapper) (_drv: {
> +      libraryToolDepends = [ self.c2hs ];

Ah I realize now I can just add it to the cabal, thanks for that, that's a much neater solution. It's fixed in [1.4.2](https://hackage.haskell.org/package/cut-the-crap-1.4.2), should build again on next update of haskell packages.
