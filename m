From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.hydra: 1.1.1 -> 1.2.0, python310Packages.omegaconf: 2.1.1 -> 2.2.2
Date: Sat, 24 Dec 2022 01:35:51 +0000
Message-ID: <181328.rc1056711827@nixpkgs.nixlore.dev>
In-Reply-To: <181328.patch.4b62b23cd003@nixpkgs.nixlore.dev>
References: <181328@nixpkgs.nixlore.dev> <181328.patch.4b62b23cd003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181328#discussion_r1056711827
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/antlr4-python3-runtime/default.nix b/pkgs/development/python-modules/antlr4-python3-runtime/default.nix
> @@ -1,11 +1,13 @@
> [...]
> +, python
> +, antlr4 }:
>  
>  buildPythonPackage rec {
>    pname = "antlr4-python3-runtime";
>    inherit (antlr4.runtime.cpp) version src;
> -  disabled = !isPy3k;
> +  disabled = python.pythonOlder "3.6";

```suggestion
  disabled = pythonOlder "3.6";
```
