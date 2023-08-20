From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pip: generate and install man pages
Date: Sun, 20 Aug 2023 20:04:25 +0000
Message-ID: <250398.rc1299428500@nixpkgs.nixlore.dev>
In-Reply-To: <250398.patch.b1c95fb84337@nixpkgs.nixlore.dev>
References: <250398@nixpkgs.nixlore.dev> <250398.patch.b1c95fb84337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250398#discussion_r1299428500
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pip/default.nix b/pkgs/development/python-modules/pip/default.nix
> @@ -36,18 +43,50 @@ buildPythonPackage rec {
> [...]
> +    # help custom docs code find pip source
> +    PYTHONPATH=$src/src:$PYTHONPATH
> +
> +    python pip_sphinxext.py
> +
> +    # explicitly setting intersphinx_mapping. to invalid files to avoid network timeouts
> +    # in theory the right files could come from the nix store
> +    sphinx-build -b man \

Have you using `sphinxHook` instead? Just out of curiosity.
