From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] staticjinja: enable tests; lift to top level
Date: Fri, 20 Nov 2020 19:58:56 +0000
Message-ID: <104401.rc527940063@nixpkgs.nixlore.dev>
In-Reply-To: <104401.patch.47ae218d9e88@nixpkgs.nixlore.dev>
References: <104401@nixpkgs.nixlore.dev> <104401.patch.47ae218d9e88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104401#discussion_r527940063
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/staticjinja/default.nix b/pkgs/development/python-modules/staticjinja/default.nix
> @@ -8,17 +8,18 @@
> [...]
> -
> -  # There are no tests on pypi
> -  doCheck = false;
> +  propagatedBuildInputs = [
> +    jinja2
> +    docopt
> +    easywatch
> +  ];

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors. Please see [pythonImportsCheck documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonimportscheck) for more information.
