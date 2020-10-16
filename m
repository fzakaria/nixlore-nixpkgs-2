From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.libsass: init at 0.20.1
Date: Fri, 16 Oct 2020 07:49:48 +0000
Message-ID: <100521.rc506137222@nixpkgs.nixlore.dev>
In-Reply-To: <100521.patch.c2211b2d7a0c@nixpkgs.nixlore.dev>
References: <100521@nixpkgs.nixlore.dev> <100521.patch.c2211b2d7a0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100521#discussion_r506137222
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libsass/default.nix b/pkgs/development/python-modules/libsass/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  propagatedBuildInputs = [
> +    six
> +  ];
> +
> +  preBuild = ''
> +    export SYSTEM_SASS=true;
> +  '';
> +

There are no tests included. Please try to checkout from source and check if they have unit tests, and try to run them. Unit tests give a good indication that they package has a high degree of validity and correctness given the python package set.

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors. Please see [pythonImportsCheck documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonimportscheck) for more information.

```

----------------------------------------------------------------------
Ran 0 tests in 0.000s
```
