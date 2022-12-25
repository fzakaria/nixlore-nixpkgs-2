From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] rocm-related: implement more derivations
Date: Sun, 25 Dec 2022 07:23:14 +0000
Message-ID: <206995.rc1056911129@nixpkgs.nixlore.dev>
In-Reply-To: <206995.patch.e539c148f39d@nixpkgs.nixlore.dev>
References: <206995@nixpkgs.nixlore.dev> <206995.patch.e539c148f39d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206995#discussion_r1056911129
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -227,6 +279,9 @@ in buildPythonPackage rec {
>      mkdir $lib
>      mv $out/${python.sitePackages}/torch/lib $lib/lib
>      ln -s $lib/lib $out/${python.sitePackages}/torch/lib
> +  '' + lib.optionalString rocmSupport ''
> +    # We need this for the import check
> +    export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:${rocmtoolkit_joined}/lib

~~There has to be a better way, since ``torchrun`` also needs this.~~ I can fix this by adding ``rocmtoolkit`` to ``propagatedBuildInputs``, depending on testing, I can lessen that to a few rocm packages.
Also getting ``ModuleNotFoundError: No module named 'typing_extensions'``, which shouldn't be the case since it's a propagated build input.
