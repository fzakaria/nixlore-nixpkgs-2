From: "evalexpr" <evalexpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.dask-image ignore more flake8 failures
Date: Sat, 08 May 2021 09:03:08 +0000
Message-ID: <122101.rc628724720@nixpkgs.nixlore.dev>
In-Reply-To: <122101.rc628546428@nixpkgs.nixlore.dev>
References: <122101@nixpkgs.nixlore.dev> <122101.rc628546428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122101#discussion_r628724720
X-GitHub-Login: evalexpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dask-image/default.nix b/pkgs/development/python-modules/dask-image/default.nix
> @@ -2,12 +2,12 @@
>  , buildPythonPackage
>  , fetchPypi
>  , dask
> -, numpy, toolz # dask[array]
> +, numpy
> +, toolz # dask[array]

~Aren't these imports necessary _for_ the `propagatedBuildInputs`? if you remove them you get `error: undefined variable 'numpy'` or similar for `toolz`~

edit: misread this initially
