From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.jinja2: fix tests
Date: Mon, 29 Nov 2021 21:11:34 +0000
Message-ID: <147537.rc758738527@nixpkgs.nixlore.dev>
In-Reply-To: <147537.rc758690561@nixpkgs.nixlore.dev>
References: <147537@nixpkgs.nixlore.dev> <147537.rc758690561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147537#discussion_r758738527
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jinja2/2.nix b/pkgs/development/python-modules/jinja2/2.nix
> @@ -23,8 +23,14 @@ buildPythonPackage rec {
>    # See https://github.com/pallets/jinja/issues/1158
>    doCheck = !stdenv.is32bit || isPy3k;
>  
> -  checkPhase = ''
> -    pytest -v tests -W ignore::ResourceWarning -W ignore::DeprecationWarning
> +  checkPhase = let
> +    pytestArgs = lib.optionals isPy3k [

I duplicated this version before upgrading the original package to a python2-incompatbile one. Python 3 uses the `default.nix`, while Python2 uses `2.nix`. All Python3 logic can be dropped from `2.nix`.
