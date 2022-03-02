From: "nepet" <nepet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clightning: add darwin support
Date: Wed, 02 Mar 2022 18:40:07 +0000
Message-ID: <162395.rc817992113@nixpkgs.nixlore.dev>
In-Reply-To: <162395.rc816986473@nixpkgs.nixlore.dev>
References: <162395@nixpkgs.nixlore.dev> <162395.rc816986473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162395#discussion_r817992113
X-GitHub-Login: nepet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/clightning/default.nix b/pkgs/applications/blockchains/clightning/default.nix
> @@ -1,23 +1,15 @@
> [...]
> +{ pkgs }:
>  let
> -  py3 = python3.withPackages (p: [ p.Mako p.mrkd ]);
> -in
> +  py3 = pkgs.python38.withPackages (p: with p; [ Mako mrkd ]);
> + 
> +  # when building on darwin we somehow have to tell make where to find gsed
> +  gsed = with pkgs; if stdenv.isDarwin then pkgs.gnused.overrideDerivation( attrs: {

By patching the package files you mean using e.g. postPatch to override every occurrence of `gsed` with `sed` in all clightning files?
