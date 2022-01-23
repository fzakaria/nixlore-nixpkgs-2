From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Package python3Packages.pygeos
Date: Sun, 23 Jan 2022 13:51:19 +0000
Message-ID: <156221.rc790279589@nixpkgs.nixlore.dev>
In-Reply-To: <156221.patch.e925610ca324@nixpkgs.nixlore.dev>
References: <156221@nixpkgs.nixlore.dev> <156221.patch.e925610ca324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156221#discussion_r790279589
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygeos/default.nix b/pkgs/development/python-modules/pygeos/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  propagatedBuildInputs = [ numpy ];
> +
> +  # The cythonized extensions are required to exist in the pygeos/ directory
> +  # for the package to function. Therefore override of buildPhase was
> +  # necessary.
> +  buildPhase = ''
> +    python setup.py build_ext --inplace && python setup.py bdist_wheel

```suggestion
    ${python.interpreter} setup.py build_ext --inplace
    ${python.interpreter} setup.py bdist_wheel
```

Needing of course to add `python` to the args.
