From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskell-language-server, stylish-haskell: Fix build on GHC 8.10.*
Date: Fri, 11 Sep 2020 09:49:59 +0000
Message-ID: <97744.rc486928510@nixpkgs.nixlore.dev>
In-Reply-To: <97744.patch.80328d9ea46a@nixpkgs.nixlore.dev>
References: <97744@nixpkgs.nixlore.dev> <97744.patch.80328d9ea46a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97744#discussion_r486928510
X-GitHub-Login: GuillaumeDesforges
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

Not sure if that's an issue in itself, but having a single update.sh makes fixing or extending with  other libs (like this PR) into one non-atomic commit. While nixpkgs is a bit blurry about its "atomic changes" policy, I think it is still a good idea to split package update and build fixes.

@cdepillabout do you consider it to not be an issue?
Should this PR be split into more atomic commits manually? (my preference)
Do we change the workflow by splitting the update scripts?
Anything else?
