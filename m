From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.jinja2: fix tests
Date: Mon, 29 Nov 2021 19:32:36 +0000
Message-ID: <147537.rc758674170@nixpkgs.nixlore.dev>
In-Reply-To: <147537.patch.23188a5f00df@nixpkgs.nixlore.dev>
References: <147537@nixpkgs.nixlore.dev> <147537.patch.23188a5f00df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147537#discussion_r758674170
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jinja2/2.nix b/pkgs/development/python-modules/jinja2/2.nix
> @@ -23,8 +23,14 @@ buildPythonPackage rec {
> [...]
> +  checkPhase = let
> +    pytestArgs = lib.optionals isPy3k [
> +      "-W ignore::ResourceWarning"
> +    ] ++ [
> +      "-W ignore::DeprecationWarning"
> +    ];
> +  in ''
> +    pytest -v tests ${toString pytestArgs}

pytestCheckHook would be a bit cleaner to use and we could save half of this construct.
