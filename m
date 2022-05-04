From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{nbclient: 0.5.11 -> 0.6.2, nbconvert: 6.4.2 -> 6.5.0, bleach: 4.1.0 -> 5.0.0}
Date: Wed, 04 May 2022 23:20:53 +0000
Message-ID: <168473.rc865456434@nixpkgs.nixlore.dev>
In-Reply-To: <168473.rc865438447@nixpkgs.nixlore.dev>
References: <168473@nixpkgs.nixlore.dev> <168473.rc865438447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168473#discussion_r865456434
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nbclient/default.nix b/pkgs/development/python-modules/nbclient/default.nix
> @@ -5,12 +5,16 @@
>  
>  buildPythonPackage rec {
>    pname = "nbclient";
> -  version = "0.5.13";
> +  version = "0.6.2";
> +  # As of version 0.6.2, there is both a setup.py and pyproject.toml. However,
> +  # the pyproject.toml does not appear to be the main entry point.

I think the question only came up because setuptools is the default format which we usually don't even set. In the future there is also little to no intensive to change format unless upstream fully switches to another one. 

Also I don't think we should add a comment for every question during review or every decision during packaging. We need to add comments to places where it is really important and we do something counter intuitive and unusual to know in the future that it isn't a code smell.
