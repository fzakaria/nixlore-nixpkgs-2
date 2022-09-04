From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmm: init at 7.7.0
Date: Sun, 04 Sep 2022 18:20:02 +0000
Message-ID: <188970.rc962351187@nixpkgs.nixlore.dev>
In-Reply-To: <188970.rc958841021@nixpkgs.nixlore.dev>
References: <188970@nixpkgs.nixlore.dev> <188970.rc958841021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188970#discussion_r962351187
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openmm/default.nix b/pkgs/development/python-modules/openmm/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    cd python
> +    export OPENMM_INCLUDE_PATH=$out/include
> +    export OPENMM_LIB_PATH=$out/lib
> +    python setup.py build && python setup.py install --prefix=$out
> +  '';
> +
> +  # Needs to explicitly set PYTHONPATH when using.
> +  #pythonImportsCheck = [ "openmm.app" ];

If the python package can't be imported it is likely broken and does not work correct.
