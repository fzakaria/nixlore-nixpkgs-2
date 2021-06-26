From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3Packages.sip: 5.5.0 -> 6.1.1, pythonPackages.pyqt5: 5.15.2 -> 5.15.4, python3Packages.pyqt-builder: 1.6.0 -> 1.10.1
Date: Sat, 26 Jun 2021 20:28:14 +0000
Message-ID: <123378.rc659220412@nixpkgs.nixlore.dev>
In-Reply-To: <123378.patch.3f667821252e@nixpkgs.nixlore.dev>
References: <123378@nixpkgs.nixlore.dev> <123378.patch.3f667821252e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123378#discussion_r659220412
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqtwebengine/default.nix b/pkgs/development/python-modules/pyqtwebengine/default.nix
> @@ -4,25 +4,23 @@
> [...]
> +  inherit (pythonPackages) buildPythonPackage python isPy3k pyqt5 enum34 sip pyqt-builder;
>  in buildPythonPackage rec {
>    pname = "PyQtWebEngine";
>    version = "5.15.4";
> -  format = "other";
> +  format = "pyproject";
> +
> +  disabled = !isPy3k;

```suggestion
  disabled = isPy27;
```
