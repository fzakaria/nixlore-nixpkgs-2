From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.jinja2: fix tests
Date: Mon, 29 Nov 2021 20:38:49 +0000
Message-ID: <147537.rc758718017@nixpkgs.nixlore.dev>
In-Reply-To: <147537.rc758690561@nixpkgs.nixlore.dev>
References: <147537@nixpkgs.nixlore.dev> <147537.rc758690561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147537#discussion_r758718017
X-GitHub-Login: r-burns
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

Not sure what you mean? Seems py2/3 compatible, there's another isPy3k conditional before this.
