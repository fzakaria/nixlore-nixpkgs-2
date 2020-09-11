From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.flask-api: remove
Date: Fri, 11 Sep 2020 13:55:18 +0000
Message-ID: <97766.rc487061594@nixpkgs.nixlore.dev>
In-Reply-To: <97766.patch.bd6dbf19713d@nixpkgs.nixlore.dev>
References: <97766@nixpkgs.nixlore.dev> <97766.patch.bd6dbf19713d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97766#discussion_r487061594
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-api/default.nix b/pkgs/development/python-modules/flask-api/default.nix
> @@ -1,9 +1,11 @@
> -{ lib, buildPythonPackage, fetchPypi, flask, markdown }:
> +{ lib, buildPythonPackage, python, fetchPypi, flask, markdown }:
>  
>  buildPythonPackage rec {
>    pname = "Flask-API";
>    version = "2.0";
>  
> +  disabled = python.isPy2;

```suggestion
  disabled = pythonOlder "3.6";
```
