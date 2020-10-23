From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pygmt: init at 0.2.0
Date: Fri, 23 Oct 2020 23:55:05 +0000
Message-ID: <101507.rc511201067@nixpkgs.nixlore.dev>
In-Reply-To: <101507.patch.df9c1f10962e@nixpkgs.nixlore.dev>
References: <101507@nixpkgs.nixlore.dev> <101507.patch.df9c1f10962e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101507#discussion_r511201067
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygmt/default.nix b/pkgs/development/python-modules/pygmt/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace pygmt/clib/loading.py \
> +      --replace "env.get(\"GMT_LIBRARY_PATH\", \"\")" "env.get(\"GMT_LIBRARY_PATH\", \"${gmt}/lib\")"
> +  '';
> +
> +  propagatedBuildInputs = [ numpy netcdf4 pandas packaging xarray ];
> +
> +  doCheck = false; # requires network access

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors. Please see [pythonImportsCheck documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonimportscheck) for more information.
