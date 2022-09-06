From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmm: init at 7.7.0
Date: Tue, 06 Sep 2022 15:38:35 +0000
Message-ID: <188970.rc963864632@nixpkgs.nixlore.dev>
In-Reply-To: <188970.rc958841021@nixpkgs.nixlore.dev>
References: <188970@nixpkgs.nixlore.dev> <188970.rc958841021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188970#discussion_r963864632
X-GitHub-Login: sheepforce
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

OK, I am building now with stdenv.mkDerivation and convert with `toPythonModule` afterwards. Looks more clean. I can also import openmm from a nix-shell. A test from within the derivation somehow seems to suffer from an import of a swig-generated interface. 
`result/lib/python3.10/site-packages/openmm/_openmm*.so` is not found before the derivation is finalised. However, the finished derivation can be imported from Python without problems.
