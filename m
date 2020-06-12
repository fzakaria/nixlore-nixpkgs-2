From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pycocotools: init at 2.0.0
Date: Fri, 12 Jun 2020 17:26:39 +0000
Message-ID: <90127.rc439550785@nixpkgs.nixlore.dev>
In-Reply-To: <90127.patch.7c71d09c1532@nixpkgs.nixlore.dev>
References: <90127@nixpkgs.nixlore.dev> <90127.patch.7c71d09c1532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90127#discussion_r439550785
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycocotools/default.nix b/pkgs/development/python-modules/pycocotools/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    numpy
> +  ];
> +
> +  checkInputs = [
> +    pytest
> +    matplotlib
> +  ];
> +

There are no tests included. Please try to checkout from source and check if they have unit tests, and try to run them. Unit tests give a good indication that they package has a high degree of validity and correctness given the python package set.

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors.

```

----------------------------------------------------------------------
Ran 0 tests in 0.000s
```
