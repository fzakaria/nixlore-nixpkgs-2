From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinxcontrib-autoapi: init at version 1.5.1
Date: Fri, 18 Sep 2020 17:00:27 +0000
Message-ID: <98202.rc491078153@nixpkgs.nixlore.dev>
In-Reply-To: <98202.patch.aac8f1e1b94e@nixpkgs.nixlore.dev>
References: <98202@nixpkgs.nixlore.dev> <98202.patch.aac8f1e1b94e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98202#discussion_r491078153
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-autoapi/default.nix b/pkgs/development/python-modules/sphinxcontrib-autoapi/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1hq96s0kg5v6zkb813k4w11rx0n1hv9iqyllsj24sa0qfsgbdzwm";
> +  };
> +
> +  propagatedBuildInputs = [ astroid jinja2 pyyaml sphinx unidecode ];
> +

There are no tests included. Please try to checkout from source and check if they have unit tests, and try to run them. Unit tests give a good indication that they package has a high degree of validity and correctness given the python package set.

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors. Please see [pythonImportsCheck documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonimportscheck) for more information.

```

----------------------------------------------------------------------
Ran 0 tests in 0.000s
```
