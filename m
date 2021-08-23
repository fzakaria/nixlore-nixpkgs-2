From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyroma: fix tests phase
Date: Mon, 23 Aug 2021 09:22:29 +0000
Message-ID: <134261.rc693806438@nixpkgs.nixlore.dev>
In-Reply-To: <134261.patch.9a58eb6fc6e9@nixpkgs.nixlore.dev>
References: <134261@nixpkgs.nixlore.dev> <134261.patch.9a58eb6fc6e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134261#discussion_r693806438
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyroma/default.nix b/pkgs/development/python-modules/pyroma/default.nix
> @@ -26,23 +25,18 @@ buildPythonPackage rec {
> [...]
> -  disabledTests = [
> -    # PyPI tests require network access
> -    "PyPITest"
> -  ];
> +  # https://github.com/regebro/pyroma/blob/3.2/Makefile#L23
> +  # PyPITest requires network access
> +  checkPhase = ''
> +    python -m unittest -k 'not PyPITest' pyroma.tests

```suggestion
    ${python.interpreter} -m unittest -k 'not PyPITest' pyroma.tests
```
