From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.pyqldb: init at 3.2.2
Date: Wed, 30 Mar 2022 15:31:50 +0000
Message-ID: <165871.rc838686109@nixpkgs.nixlore.dev>
In-Reply-To: <165871.patch.4e2a9675660d@nixpkgs.nixlore.dev>
References: <165871@nixpkgs.nixlore.dev> <165871.patch.4e2a9675660d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165871#discussion_r838686109
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ionhash/default.nix b/pkgs/development/python-modules/ionhash/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace setup.py --replace "'pytest-runner'," ""
> +  '';
> +
> +  propagatedBuildInputs = [ amazon-ion six ];
> +
> +  checkInputs = [ pytestCheckHook ];

```
ImportError while loading conftest '/build/source/tests/conftest.py'.
tests/__init__.py:18: in <module>
    from collections import MutableMapping, OrderedDict
E   ImportError: cannot import name 'MutableMapping' from 'collections' (/nix/store/7mv9crg6y9bxgn39ynhkkwi3lhhsqhaj-python3-3.10.2/lib/python3.10/collections/__init__.py)
builder for '/nix/store/lb3d66y8z1j94nz06d0fnjgg18331zsj-python3.10-ionhash-1.2.1.drv' failed with exit code 4
cannot build derivation '/nix/store/j0k9nhbqy34sjv0l3p2w66a9w6al3h1b-python3.10-pyqldb-3.2.2.drv': 1 dependencies couldn't be built
```
