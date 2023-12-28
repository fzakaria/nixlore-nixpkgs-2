From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azurePkgs: ensure azure namespace is specified
Date: Thu, 28 Dec 2023 22:35:28 +0000
Message-ID: <167248.rc1437907112@nixpkgs.nixlore.dev>
In-Reply-To: <167248.patch.f80fce480724@nixpkgs.nixlore.dev>
References: <167248@nixpkgs.nixlore.dev> <167248.patch.f80fce480724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167248#discussion_r1437907112
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/azure-common/default.nix b/pkgs/development/python-modules/azure-common/default.nix
> @@ -23,12 +23,10 @@ buildPythonPackage rec {
>      azure-nspkg
>    ] ++ lib.optionals (!isPy3k) [ setuptools ]; # need for namespace lookup
>  
> -  postInstall = if isPy3k then "" else ''
> -    echo "__import__('pkg_resources').declare_namespace(__name__)" >> "$out/lib/${python.libPrefix}"/site-packages/azure/__init__.py
> -  '';
> -
>    doCheck = false;

The code upstream seems to have changed slightly but I believe the issue is still relevant : 
```
  propagatedBuildInputs = [
    azure-nspkg
  ] ++ lib.optionals (!isPy3k) [ setuptools ]; # need for namespace lookup

  postInstall = lib.optionalString (!isPy3k) ''
    echo "__import__('pkg_resources').declare_namespace(__name__)" >> "$out/lib/${python.libPrefix}"/site-packages/azure/__init__.py
  '';
```
