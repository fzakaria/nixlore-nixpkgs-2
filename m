From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tubeup: init at 0.0.19
Date: Sun, 05 Jul 2020 23:27:55 +0000
Message-ID: <92387.rc449930443@nixpkgs.nixlore.dev>
In-Reply-To: <92387.patch.962fa0207e1d@nixpkgs.nixlore.dev>
References: <92387@nixpkgs.nixlore.dev> <92387.patch.962fa0207e1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92387#discussion_r449930443
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tubeup/default.nix b/pkgs/development/python-modules/tubeup/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace setup.py --replace "docopt==0.6.2" "docopt"
> +  '';
> +
> +  propagatedBuildInputs = [ internetarchive docopt youtube-dl ];
> +

There are no tests included. Please try to checkout from source and check if they have unit tests, and try to run them. Unit tests give a good indication that they package has a high degree of validity and correctness given the python package set.

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors.

```

----------------------------------------------------------------------
Ran 0 tests in 0.000s
```
