From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sip_5: init at 5.5.0
Date: Fri, 15 Jan 2021 06:13:22 +0000
Message-ID: <108041.rc557885121@nixpkgs.nixlore.dev>
In-Reply-To: <108041.patch.6347fdf07101@nixpkgs.nixlore.dev>
References: <108041@nixpkgs.nixlore.dev> <108041.patch.6347fdf07101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108041#discussion_r557885121
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqt/5.x.nix b/pkgs/development/python-modules/pyqt/5.x.nix
> @@ -116,7 +132,20 @@ in buildPythonPackage rec {
> [...]
> -  installCheckPhase = let
> +  ${if isPy3k then "pythonImportsCheck" else null} = [
> +    "PyQt5"
> +    "PyQt5.QtCore"
> +    "PyQt5.QtQml"
> +    "PyQt5.QtWidgets"
> +    "PyQt5.QtGui"
> +  ]

more canonical way of expressing this
```suggestion
  pythonImportsCheck = lib.optionals isPy3k ([
    "PyQt5"
    "PyQt5.QtCore"
    "PyQt5.QtQml"
    "PyQt5.QtWidgets"
    "PyQt5.QtGui"
  ]
  ....
  );
```
