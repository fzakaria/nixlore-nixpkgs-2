From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.numba: add setuptools dependency
Date: Mon, 08 Feb 2021 18:46:39 +0000
Message-ID: <112426.rc572284420@nixpkgs.nixlore.dev>
In-Reply-To: <112426.patch.53b7f010b8eb@nixpkgs.nixlore.dev>
References: <112426@nixpkgs.nixlore.dev> <112426.patch.53b7f010b8eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112426#discussion_r572284420
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numba/default.nix b/pkgs/development/python-modules/numba/default.nix
> @@ -26,8 +23,7 @@ buildPythonPackage rec {
>  
>    NIX_CFLAGS_COMPILE = lib.optionalString stdenv.isDarwin "-I${libcxx}/include/c++/v1";
>  
> -  propagatedBuildInputs = [numpy llvmlite]
> -    ++ lib.optionals isPy27 [ funcsigs singledispatch];
> +  propagatedBuildInputs = [numpy llvmlite setuptools];

since we are editting the file anyway.
```suggestion
  propagatedBuildInputs = [ numpy llvmlite setuptools ];
```
