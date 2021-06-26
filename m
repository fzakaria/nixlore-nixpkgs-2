From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3Packages.sip: 5.5.0 -> 6.1.1, pythonPackages.pyqt5: 5.15.2 -> 5.15.4, python3Packages.pyqt-builder: 1.6.0 -> 1.10.1
Date: Sat, 26 Jun 2021 20:28:24 +0000
Message-ID: <123378.rc659220442@nixpkgs.nixlore.dev>
In-Reply-To: <123378.patch.015fa4e53e0f@nixpkgs.nixlore.dev>
References: <123378@nixpkgs.nixlore.dev> <123378.patch.015fa4e53e0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123378#discussion_r659220442
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqt/5.x.nix b/pkgs/development/python-modules/pyqt/5.x.nix
> @@ -47,19 +33,21 @@ let
> [...]
>  in buildPythonPackage rec {
>    pname = "PyQt5";
> -  version = "5.15.2";
> -  format = "other";
> +  version = "5.15.4";
> +  format = "pyproject";
> +
> +  disabled = !isPy3k;

```suggestion
  disabled = isPy27;
```
