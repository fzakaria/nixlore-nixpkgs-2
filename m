From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.reedsolo: init at 1.5.4
Date: Sat, 14 Nov 2020 01:36:15 +0000
Message-ID: <103615.rc523334894@nixpkgs.nixlore.dev>
In-Reply-To: <103615.patch.b1dc63d8156a@nixpkgs.nixlore.dev>
References: <103615@nixpkgs.nixlore.dev> <103615.patch.b1dc63d8156a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103615#discussion_r523334894
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/reedsolo/default.nix b/pkgs/development/python-modules/reedsolo/default.nix
> @@ -0,0 +1,17 @@
> [...]
> +  pname = "reedsolo";
> +  version = "1.5.4";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "09q15ji9iac3nmmxrcdvz8ynldvvqanqy3hs6q3cp327hgf5rcmq";
> +  };
> +

There are no tests included. Please try to checkout from source and check if they have unit tests, and try to run them. Unit tests give a good indication that they package has a high degree of validity and correctness given the python package set.

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors. Please see [pythonImportsCheck documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonimportscheck) for more information.

```

----------------------------------------------------------------------
Ran 0 tests in 0.000s
```
