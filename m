From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cut-the-crap: Depend on c2hs
Date: Mon, 31 Aug 2020 00:27:28 +0000
Message-ID: <96681.rc479836333@nixpkgs.nixlore.dev>
In-Reply-To: <96681.patch.ff7f281b4e09@nixpkgs.nixlore.dev>
References: <96681@nixpkgs.nixlore.dev> <96681.patch.ff7f281b4e09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96681#discussion_r479836333
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -722,6 +722,7 @@ self: super: builtins.intersectAttrs super {
>    cut-the-crap =
>      let path = pkgs.stdenv.lib.makeBinPath [ pkgs.ffmpeg_3 ];
>      in overrideCabal (addBuildTool super.cut-the-crap pkgs.makeWrapper) (_drv: {
> +      libraryToolDepends = [ self.c2hs ];

Is `c2hs` not in the .cabal file upstream?  If not, could you fix it by sending a PR upstream?

Also, if I remember correctly, I think the maintainer of cut-the-crap is active here in nixpkgs.  You might want to directly ping them for any reviews/questions.
