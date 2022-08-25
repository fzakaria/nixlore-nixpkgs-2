From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix crosscompile pybind11
Date: Thu, 25 Aug 2022 21:01:10 +0000
Message-ID: <188226.rc955420319@nixpkgs.nixlore.dev>
In-Reply-To: <188226.patch.1725792452dc@nixpkgs.nixlore.dev>
References: <188226@nixpkgs.nixlore.dev> <188226.patch.1725792452dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188226#discussion_r955420319
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pybind11/default.nix b/pkgs/development/python-modules/pybind11/default.nix
> @@ -34,9 +34,9 @@ buildPythonPackage rec {
>      "-DBoost_INCLUDE_DIR=${lib.getDev boost}/include"
>      "-DEIGEN3_INCLUDE_DIR=${lib.getDev eigen}/include/eigen3"
>      "-DBUILD_TESTING=on"
> -  ] ++ lib.optionals (python.isPy3k && !stdenv.cc.isClang) [
> -    "-DPYBIND11_CXX_STANDARD=-std=c++17"
> -  ];
> +    "-DPYTHON_EXECUTABLE:FILEPATH=${python.pythonForBuild}/bin/python"

```suggestion
    "-DPYTHON_EXECUTABLE:FILEPATH=${python.pythonForBuild.interpreter}"
```
