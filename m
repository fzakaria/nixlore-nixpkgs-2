From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.west: init at 0.7.2
Date: Wed, 08 Jul 2020 17:08:44 +0000
Message-ID: <92713.rc451698569@nixpkgs.nixlore.dev>
In-Reply-To: <92713.patch.cb5a1a1f5e59@nixpkgs.nixlore.dev>
References: <92713@nixpkgs.nixlore.dev> <92713.patch.cb5a1a1f5e59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92713#discussion_r451698569
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/west/default.nix b/pkgs/development/python-modules/west/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    pyyaml
> +    pykwalify
> +  ];
> +
> +  checkInputs = [
> +    pytest
> +  ];
> +

There are no tests included. Please try to checkout from source and check if they have unit tests, and try to run them. Unit tests give a good indication that they package has a high degree of validity and correctness given the python package set.

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors.

```

----------------------------------------------------------------------
Ran 0 tests in 0.000s
```
