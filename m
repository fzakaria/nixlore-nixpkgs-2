From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytest-factoryboy: init at 2.0.3
Date: Mon, 01 Jun 2020 16:17:17 +0000
Message-ID: <89248.rc433341438@nixpkgs.nixlore.dev>
In-Reply-To: <89248.patch.ca175376602b@nixpkgs.nixlore.dev>
References: <89248@nixpkgs.nixlore.dev> <89248.patch.ca175376602b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89248#discussion_r433341438
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-factoryboy/default.nix b/pkgs/development/python-modules/pytest-factoryboy/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  # The project uses tox, which we can't. So we simply run pytest manually.
> +  checkInputs = with pythonPackages; [
> +    pytest
> +    pytestcache
> +    pytestcov
> +    pytestpep8
> +    mock
> +  ];

When you make these all single arguments, then you can remove ``pythonPackages``:
```suggestion
  checkInputs = [
    pytestCheckHook
    pytestcache
    pytestcov
    pytestpep8
    mock
  ];
```
I also suggest using ``pytestCheckHook`` to run pytest in the check phase.

Also, is pep8 necessary to run? That's more a backend formatting thing, and it could cause undesired Nix errors if something is slightly malformatted. I would suggest removing ``pytestpep8`` here and ``--pep8`` from ``pytestFlagsArray``.
