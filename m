From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] rocm-related: implement more derivations
Date: Mon, 26 Dec 2022 07:44:20 +0000
Message-ID: <206995.rc1057115960@nixpkgs.nixlore.dev>
In-Reply-To: <206995.rc1056911129@nixpkgs.nixlore.dev>
References: <206995@nixpkgs.nixlore.dev> <206995.rc1056911129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206995#discussion_r1057115960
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

Removing ``typing-extensions`` from ``propagatedBuildInputs`` and linking it's site-packages contents to torch's site-packages works.
