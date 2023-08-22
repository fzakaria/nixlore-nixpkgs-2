From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pip: generate and install man pages
Date: Tue, 22 Aug 2023 15:50:11 +0000
Message-ID: <250398.rc1301853781@nixpkgs.nixlore.dev>
In-Reply-To: <250398.rc1301851167@nixpkgs.nixlore.dev>
References: <250398@nixpkgs.nixlore.dev> <250398.rc1301851167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250398#discussion_r1301853781
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pip/default.nix b/pkgs/development/python-modules/pip/default.nix
> @@ -36,18 +39,53 @@ buildPythonPackage rec {
> [...]
> +    substituteInPlace html/conf.py --replace '"sphinx.ext.intersphinx",' "#"sphinx.ext.intersphinx","
> +
> +    # remove sphinx extensions used in html generation and not used in man generation
> +    # sphinxcontrib.towncrier is not currently packaged in nixpkgs
> +    substituteInPlace html/conf.py --replace '"sphinx_copybutton",' "#"sphinx_copybutton","
> +    substituteInPlace html/conf.py --replace '"sphinx_inline_tabs",' "#"sphinx_inline_tabs","
> +    substituteInPlace html/conf.py --replace '"sphinxcontrib.towncrier",' "#"sphinxcontrib.towncrier","
> +    substituteInPlace html/conf.py --replace '"myst_parser",' "#"myst_parser","

Maybe also the later argument could be an empty string - to simplify reading.
