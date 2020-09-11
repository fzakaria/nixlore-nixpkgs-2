From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskell-language-server, stylish-haskell: Fix build on GHC 8.10.*
Date: Fri, 11 Sep 2020 12:43:10 +0000
Message-ID: <97744.rc487018642@nixpkgs.nixlore.dev>
In-Reply-To: <97744.rc486928510@nixpkgs.nixlore.dev>
References: <97744@nixpkgs.nixlore.dev> <97744.rc486928510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97744#discussion_r487018642
X-GitHub-Login: cdepillabout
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

I don't particularly worry about it that much.  I agree that it is a good idea to have atomic changes, but there is some trade-off with making it unreasonably challenging for people to contribute.

If you don't split out your commits, I guess you run the risk of having a whole bunch of unrelated changes reverted if something in one of your commits needs to be reverted.

I would be fine with the HLS stuff all going into one commit, since it is all basically related anyway.
