From: "dgliwka" <dgliwka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.hypercorn: init at 0.11.2
Date: Wed, 19 May 2021 20:58:22 +0000
Message-ID: <123697.rc635580406@nixpkgs.nixlore.dev>
In-Reply-To: <123697.rc635522548@nixpkgs.nixlore.dev>
References: <123697@nixpkgs.nixlore.dev> <123697.rc635522548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123697#discussion_r635580406
X-GitHub-Login: dgliwka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hypercorn/default.nix b/pkgs/development/python-modules/hypercorn/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ wsproto toml h2 priority ]
> +  ++ lib.optionals (pythonOlder "3.8") [ typing-extensions ];
> +
> +  checkInputs = [ tox ];
> +
> +  checkPhase = "tox -e py37,py38,py39 -s";

They tell to just use `tox`, but if I do it like `checkPhase = "tox"` it fails to test and build because of this error:
```
ERROR:   docs: could not install deps [git+https://github.com/pandas-dev/pydata-sphinx-theme.git@master, sphinx, trio]; v = InvocationError('/private/tmp/nix-build-python3.9-Hypercorn-0.11.2.drv-0/source/.tox/docs/bin/python -m pip install git+https://github.com/pandas-dev/pydata-sphinx-theme.git@master sphinx trio', 1)
  format: commands succeeded
ERROR:   mypy: commands failed
ERROR:  py37: InterpreterNotFound: python3.7
ERROR:  py38: InterpreterNotFound: python3.8
  py39: commands succeeded
  pep8: commands succeeded
  setuppy: commands succeeded
ERROR:   manifest: commands failed

builder for '/nix/store/lfcgi79c2gsahnyx5bd9vxhblphwvmpp-python3.9-Hypercorn-0.11.2.drv' failed with exit code 1
```
I build it with command `nix-build -I $NIXPKGS -A python39Packages.hypercorn`.
