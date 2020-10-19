From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pysychonaut: init at 0.6.0
Date: Mon, 19 Oct 2020 15:28:40 +0000
Message-ID: <101063.rc507845613@nixpkgs.nixlore.dev>
In-Reply-To: <101063.patch.0e9c5297fefa@nixpkgs.nixlore.dev>
References: <101063@nixpkgs.nixlore.dev> <101063.patch.0e9c5297fefa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101063#discussion_r507845613
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysychonaut/default.nix b/pkgs/development/python-modules/pysychonaut/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  preConfigure = ''
> +    substituteInPlace setup.py --replace "bs4" "beautifulsoup4"
> +  '';
> +
> +  propagatedBuildInputs = [ requests requests-cache beautifulsoup4 ];
> +
> +  pythonImportsCheck = [ "pysychonaut" ];
> +

There are no tests included. Please try to checkout from source and check if they have unit tests, and try to run them. Unit tests give a good indication that they package has a high degree of validity and correctness given the python package set.

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors. Please see [pythonImportsCheck documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonimportscheck) for more information.

```

----------------------------------------------------------------------
Ran 0 tests in 0.000s
```
