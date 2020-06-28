From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Python fbprophet
Date: Sun, 28 Jun 2020 04:48:49 +0000
Message-ID: <91701.rc446599843@nixpkgs.nixlore.dev>
In-Reply-To: <91701.patch.f518506ae413@nixpkgs.nixlore.dev>
References: <91701@nixpkgs.nixlore.dev> <91701.patch.f518506ae413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91701#discussion_r446599843
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pystan/default.nix b/pkgs/development/python-modules/pystan/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    inherit pname version;
> +    sha256 = "0f5hbv9dhsx3b5yn5kpq5pwi1kxzmg4mdbrndyz2p8hdpj6sv2zs";
> +  };
> +
> +  buildInputs = [ numpy cython ];
> +  propagatedBuildInputs = [ ];
> +
> +  doCheck = false;

```suggestion
  doCheck = false;
```
There are no tests included. Please try to checkout from source and check if they have unit tests, and try to run them. Unit tests give a good indication that they package has a high degree of validity and correctness given the python package set.

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors.
