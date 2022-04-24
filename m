From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.jupyterlab_server: fix test execution
Date: Sun, 24 Apr 2022 23:29:46 +0000
Message-ID: <170154.rc857191490@nixpkgs.nixlore.dev>
In-Reply-To: <170154.patch.557b9aebd653@nixpkgs.nixlore.dev>
References: <170154@nixpkgs.nixlore.dev> <170154.patch.557b9aebd653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170154#discussion_r857191490
X-GitHub-Login: Artturin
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

arch disables `test_translation_api` but i assumed it was just because it used internet https://github.com/archlinux/svntogit-community/commit/c764aeeefb3afaac6a7a37a69e6890b80656e2d4
