From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bpython: fix build
Date: Tue, 27 Apr 2021 21:06:52 +0000
Message-ID: <120909.rc621600945@nixpkgs.nixlore.dev>
In-Reply-To: <120909.rc621504960@nixpkgs.nixlore.dev>
References: <120909@nixpkgs.nixlore.dev> <120909.rc621504960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120909#discussion_r621600945
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cwcwidth/default.nix b/pkgs/development/python-modules/cwcwidth/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1azrphpkcyggg38xvkfb9dpc4xmmm90p02kf8dkqd4d6j5w96aj8";
> +  };
> +
> +  nativeBuildInputs = [ cython ];
> +

The test failure is probably due to the same issue with not finding the properly cythonized code as in https://github.com/NixOS/nixpkgs/pull/82410#issuecomment-826402669 (see my workaround in https://github.com/NixOS/nixpkgs/pull/82410#issuecomment-827186298).

I try to avoid the default test command (i.e. the ``setuptoolsCheckPhase``) b/c that runs effectively ``python setup.py test``, which is being deprecated https://github.com/pypa/setuptools/issues/1684. If you use ``format="pyproject"``, then you're effectively forced to use ``pytestCheckHook`` (or a custom ``checkPhase``) b/c the tests aren't auto-run: https://github.com/NixOS/nixpkgs/blob/282473158cf8fafb736ed2a09f328be8b7ed2efa/pkgs/development/interpreters/python/mk-python-derivation.nix#L155-L163
