From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.nestedtext: init at 1.2
Date: Fri, 30 Oct 2020 04:37:47 +0000
Message-ID: <101109.rc514843690@nixpkgs.nixlore.dev>
In-Reply-To: <101109.patch.050aad187bc9@nixpkgs.nixlore.dev>
References: <101109@nixpkgs.nixlore.dev> <101109.patch.050aad187bc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101109#discussion_r514843690
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/inform/default.nix b/pkgs/development/python-modules/inform/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0dvc5klbnbryrvspp45nmlg02g40j7xspcz7lqsm0c0dj0z29zdz";
> +  };
> +
> +  propagatedBuildInputs = [ arrow six ];
> +

There are no tests included. Please try to checkout from source and check if they have unit tests, and try to run them. Unit tests give a good indication that they package has a high degree of validity and correctness given the python package set.

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors. Please see [pythonImportsCheck documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonimportscheck) for more information.
