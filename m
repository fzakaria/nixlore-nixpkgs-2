From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] rocm-related: implement more derivations
Date: Sun, 25 Dec 2022 07:58:53 +0000
Message-ID: <206995.rc1056914609@nixpkgs.nixlore.dev>
In-Reply-To: <206995.rc1056911129@nixpkgs.nixlore.dev>
References: <206995@nixpkgs.nixlore.dev> <206995.rc1056911129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206995#discussion_r1056914609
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

Perhaps this is relevant?
```console
python3.10-torch> /build/source/dist /build/source
python3.10-torch> Processing ./torch-1.13.0-cp310-cp310-linux_x86_64.whl
python3.10-torch> Requirement already satisfied: typing-extensions in /nix/store/b5zpk8l12yvqfgsb79z6gbibf8g4ny17-python3.10-typing-extensions-4.3.0/lib/python3.10/site-packages (from torch==1.13.0) (4.3.0)
python3.10-torch> Installing collected packages: torch
python3.10-torch> Successfully installed torch-1.13.0
python3.10-torch> /build/source
python3.10-torch> Finished executing pipInstallPhase
```
