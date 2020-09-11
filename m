From: "Galagora" <Galagora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskell-language-server, stylish-haskell: Fix build on GHC 8.10.*
Date: Fri, 11 Sep 2020 11:35:24 +0000
Message-ID: <97744.rc486986410@nixpkgs.nixlore.dev>
In-Reply-To: <97744.rc486928510@nixpkgs.nixlore.dev>
References: <97744@nixpkgs.nixlore.dev> <97744.rc486928510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97744#discussion_r486986410
X-GitHub-Login: Galagora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/haskell/haskell-language-server/hls-ghcide.nix b/pkgs/development/tools/haskell/haskell-language-server/hls-ghcide.nix
> @@ -5,21 +5,20 @@
> [...]
> +, stdenv, stm, syb, tasty, tasty-expected-failure, tasty-hunit
> +, tasty-quickcheck, tasty-rerun, text, time, transformers, unix
> +, unordered-containers, utf8-string, yaml
>  }:
>  mkDerivation {
>    pname = "ghcide";
> -  version = "0.2.0";
> +  version = "0.3.0";

I split out the commits and added a note to update.sh to remind others to do the same. I don't think the script should be split out; you'll probably want to test the binary with all the automated updates applied, and you'll probably want to commit only after the binary works.
