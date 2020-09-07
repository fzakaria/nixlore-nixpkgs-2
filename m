From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix paperless and other Python pkgs
Date: Mon, 07 Sep 2020 17:38:08 +0000
Message-ID: <97283.rc484531824@nixpkgs.nixlore.dev>
In-Reply-To: <97283.patch.b28deb1e40ab@nixpkgs.nixlore.dev>
References: <97283@nixpkgs.nixlore.dev> <97283.patch.b28deb1e40ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97283#discussion_r484531824
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-picklefield/default.nix b/pkgs/development/python-modules/django-picklefield/default.nix
> @@ -11,6 +11,9 @@ buildPythonPackage rec {
>  
>    propagatedBuildInputs = [ django ];
>  
> +  # The PyPi source is missing test files
> +  doCheck = false;
> +

There are no tests included. Please try to checkout from source and check if they have unit tests, and try to run them. Unit tests give a good indication that they package has a high degree of validity and correctness given the python package set.

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors. Please see [pythonImportsCheck documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonimportscheck) for more information.
