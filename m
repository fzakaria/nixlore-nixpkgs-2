From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmm: init at 7.7.0
Date: Thu, 08 Sep 2022 07:38:02 +0000
Message-ID: <188970.rc965609914@nixpkgs.nixlore.dev>
In-Reply-To: <188970.rc962355581@nixpkgs.nixlore.dev>
References: <188970@nixpkgs.nixlore.dev> <188970.rc962355581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188970#discussion_r965609914
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openmm/default.nix b/pkgs/development/python-modules/openmm/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +  # "make PythonInstall" wants to install into the store-path of the python executable.
> +  # Therefore, execute setup.py manually and choose the appropriate prefix.
> +  postInstall = ''
> +    cd python
> +    export OPENMM_INCLUDE_PATH=$out/include
> +    export OPENMM_LIB_PATH=$out/lib
> +    python setup.py build && python setup.py install --prefix=$out

OK, building with stdenv.mkDerivation now and the python bindings are optional. Thus i am using the `python3Packages.python.interpreter` now.
