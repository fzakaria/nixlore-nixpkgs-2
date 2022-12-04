From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mip: init at 1.14.1
Date: Sun, 04 Dec 2022 00:51:07 +0000
Message-ID: <197222.rc1038890478@nixpkgs.nixlore.dev>
In-Reply-To: <197222.rc1038790049@nixpkgs.nixlore.dev>
References: <197222@nixpkgs.nixlore.dev> <197222.rc1038790049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197222#discussion_r1038890478
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mip/default.nix b/pkgs/development/python-modules/mip/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +    # those paths point to the Nix store, which no longer contains the test
> +    # data. This patch hardcodes the data path to point to the source directory.
> +    ./test-data-path.patch
> +  ];
> +
> +  # buildPythonPackage invokes setup.py directly, but MIP does not provide one
> +  postPatch = ''
> +    cat > setup.py << EOF

Unfortunately, it is our buildPythonPackage to be at fault, here.

The world is moving on with [PEP 517](https://peps.python.org/pep-0517/), and distutils [has been deprecating](https://setuptools.pypa.io/en/latest/userguide/quickstart.html#setuppy-discouraged) direct invocation of setup.py. In order to support older workflows, the current recommendation is to [create a stub setup.py](https://setuptools.pypa.io/en/latest/userguide/quickstart.html#setup-py) containing only a call to `setup()`, which will then cause the build system to parse `pyproject.toml`.

This will no longer be necessary once our Python infrastructure will correctly support PEP 517-style builds, where [build](https://pypa-build.readthedocs.io/en/latest/) is invoked as a generic frontend driver, instead.
