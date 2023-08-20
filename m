From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pip: generate and install man pages
Date: Sun, 20 Aug 2023 20:59:37 +0000
Message-ID: <250398.rc1299434178@nixpkgs.nixlore.dev>
In-Reply-To: <250398.rc1299428500@nixpkgs.nixlore.dev>
References: <250398@nixpkgs.nixlore.dev> <250398.rc1299428500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250398#discussion_r1299434178
X-GitHub-Login: anund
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

Initially I looked at it as incompatible because of the pre-req coming from `python pip_sphinxext.py`. I'll have a look at using the hook just for this step and let you know.
