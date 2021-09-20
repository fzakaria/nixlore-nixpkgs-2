From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/games: switch to fetchFromGitHub
Date: Mon, 20 Sep 2021 14:50:05 +0000
Message-ID: <138531.rc712240712@nixpkgs.nixlore.dev>
In-Reply-To: <138531.patch.4226cedf26c6@nixpkgs.nixlore.dev>
References: <138531@nixpkgs.nixlore.dev> <138531.patch.4226cedf26c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138531#discussion_r712240712
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/uqm/3dovideo.nix b/pkgs/games/uqm/3dovideo.nix
> @@ -13,13 +13,15 @@ let
>      slides.intro = 3DOVID:addons/3dovideo/intro/intro.duk
>    '' + lib.concatMapStrings makeSpin (lib.range 0 24));
>  
> -  helper = with haskellPackages; mkDerivation {
> +  helper = with haskellPackages; mkDerivation rec {
>      pname = "uqm3donix";

any idea why this is not built?
