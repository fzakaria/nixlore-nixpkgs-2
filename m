From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.lark-parser: 0.11.2 -> 0.11.3, python3Packages.cassandra-driver: 3.24.0 -> 3.25.0, pythonPackages.gremlinpython: unbreak
Date: Fri, 07 May 2021 20:13:38 +0000
Message-ID: <121719.rc628484660@nixpkgs.nixlore.dev>
In-Reply-To: <121719.patch.7c6b8698e3db@nixpkgs.nixlore.dev>
References: <121719@nixpkgs.nixlore.dev> <121719.patch.7c6b8698e3db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121719#discussion_r628484660
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gremlinpython/default.nix b/pkgs/development/python-modules/gremlinpython/default.nix
> @@ -22,26 +32,44 @@ buildPythonPackage rec {
> [...]
>    '';
> 
> -  nativeBuildInputs = [ pytestrunner ];  # simply to placate requirements
> -  propagatedBuildInputs = [ six isodate tornado aenum ];
> +  # setup-requires requirements
> +  nativeBuildInputs = [
> +    importlib-metadata
> +    pytestrunner

```suggestion
```
