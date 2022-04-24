From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.jupyterlab_server: fix test execution
Date: Sun, 24 Apr 2022 23:39:02 +0000
Message-ID: <170154.rc857192232@nixpkgs.nixlore.dev>
In-Reply-To: <170154.rc857191490@nixpkgs.nixlore.dev>
References: <170154@nixpkgs.nixlore.dev> <170154.rc857191490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170154#discussion_r857192232
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyterlab_server/default.nix b/pkgs/development/python-modules/jupyterlab_server/default.nix
> @@ -25,7 +25,11 @@ buildPythonPackage rec {
>    };
>  
>    postPatch = ''
> -    sed -i "/^addopts/d" pyproject.toml
> +    substituteInPlace pyproject.toml \
> +      --replace "--cov jupyterlab_server --cov-report term-missing --cov-report term:skip-covered" ""
> +
> +    # translation tests try to install additional packages into read only paths

We can also go that route but I am not sure if that is enough to prevent it from installing the language packs.

See https://github.com/jupyterlab/jupyterlab_server/blob/v2.12.0/tests/test_translation_api.py#L27-L28
