From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.pybind11: don't build tests if cross compiling
Date: Sun, 13 Nov 2022 22:54:35 +0000
Message-ID: <200845.rc1020978503@nixpkgs.nixlore.dev>
In-Reply-To: <200845.patch.19c5ad8058d5@nixpkgs.nixlore.dev>
References: <200845@nixpkgs.nixlore.dev> <200845.patch.19c5ad8058d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200845#discussion_r1020978503
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pybind11/default.nix b/pkgs/development/python-modules/pybind11/default.nix
> @@ -33,10 +33,17 @@ buildPythonPackage rec {
>  
>    dontUseCmakeBuildDir = true;
>  
> +  # Don't build tests if not needed, read the doInstallCheck value at runtime
> +  preConfigure = ''
> +    echo doInstallCheck is $doInstallCheck

```suggestion
```
