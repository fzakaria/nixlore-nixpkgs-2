From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{pyqt3d,pyqtchart,pyqtdatavisualization}: init; python3Packages.pyqt5: add options
Date: Sat, 20 May 2023 18:57:30 +0000
Message-ID: <230545.rc1199647760@nixpkgs.nixlore.dev>
In-Reply-To: <230545.patch.de21e91ff9b4@nixpkgs.nixlore.dev>
References: <230545@nixpkgs.nixlore.dev> <230545.patch.de21e91ff9b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230545#discussion_r1199647760
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqtdatavisualization/default.nix b/pkgs/development/python-modules/pyqtdatavisualization/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  pname = "PyQtDataVisualization";
> +  version = "5.15.5";
> +  format = "pyproject";
> +
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchPypi {
> +    inherit pname version;

```suggestion
  pname = "pyqtdatavisualization";
  version = "5.15.5";
  format = "pyproject";

  disabled = pythonOlder "3.7";

  src = fetchPypi {
    pname = "PyQtDataVisualization";
    inherit version;
```
we normalize the pnames and attrs, see the python docs
