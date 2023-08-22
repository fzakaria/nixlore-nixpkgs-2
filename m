From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pip: generate and install man pages
Date: Tue, 22 Aug 2023 07:41:35 +0000
Message-ID: <250398.rc1301164140@nixpkgs.nixlore.dev>
In-Reply-To: <250398.patch.b1c95fb84337@nixpkgs.nixlore.dev>
References: <250398@nixpkgs.nixlore.dev> <250398.patch.b1c95fb84337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250398#discussion_r1301164140
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pip/default.nix b/pkgs/development/python-modules/pip/default.nix
> @@ -36,14 +43,48 @@ buildPythonPackage rec {
> [...]
> +    "out"
> +    "man"
>    ];
>  
> +  postBuild = ''
> +    cd docs
> +    # remove intersphinx extension as it reaches out to the internet and is not needed for man page generation
> +    sed -i '/"sphinx.ext.intersphinx",/d' html/conf.py

Reading [the file](https://github.com/pypa/pip/blob/23.2.1/docs/html/conf.py) now, it should be safe, or even safer to use `substituteInPlace`. This way you'd at least get a warning in the future when the substitution doesn't apply anymore.
