From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyvips: init at 2.1.12
Date: Sat, 26 Sep 2020 19:02:21 +0000
Message-ID: <98866.rc495485548@nixpkgs.nixlore.dev>
In-Reply-To: <98866.patch.9742486e845b@nixpkgs.nixlore.dev>
References: <98866@nixpkgs.nixlore.dev> <98866.patch.9742486e845b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98866#discussion_r495485548
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyvips/default.nix b/pkgs/development/python-modules/pyvips/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    python3Packages.pkgconfig
> +  ];
> +
> +  propagatedBuildInputs = [
> +    python3Packages.cffi
> +  ];
> +
> +  doCheck = false;

There are no tests included. Please try to checkout from source and check if they have unit tests, and try to run them. Unit tests give a good indication that they package has a high degree of validity and correctness given the python package set.

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors. Please see [pythonImportsCheck documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonimportscheck) for more information.
