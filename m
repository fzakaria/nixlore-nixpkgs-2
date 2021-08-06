From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdtoolkit: init at 3.2.7, js2py: init at 0.71, pyjsparser: init at 2.7.1
Date: Fri, 06 Aug 2021 07:22:28 +0000
Message-ID: <132796.rc684006730@nixpkgs.nixlore.dev>
In-Reply-To: <132796.patch.1e5a4f5a300b@nixpkgs.nixlore.dev>
References: <132796@nixpkgs.nixlore.dev> <132796.patch.1e5a4f5a300b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132796#discussion_r684006730
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/js2py/default.nix b/pkgs/development/python-modules/js2py/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit version;
> +    pname = "Js2Py";
> +    sha256 = "sha256-pBsQCd0UmK59Q2v6WslSoIypKku54x3Kbou5ZrSff84=";
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [ six pyjsparser tzlocal ];

```suggestion
{ lib, buildPythonPackage, fetchPypi, six, pyjsparser, tzlocal }:

buildPythonPackage rec {
  pname = "js2py";
  version = "0.71";

  src = fetchPypi {
    inherit version;
    pname = "Js2Py";
    sha256 = "sha256-pBsQCd0UmK59Q2v6WslSoIypKku54x3Kbou5ZrSff84=";
  };

  propagatedBuildInputs = [ six pyjsparser tzlocal ];
```
