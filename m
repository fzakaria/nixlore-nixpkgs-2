From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] jax/jaxlib upgrade
Date: Wed, 14 Jun 2023 12:32:47 +0000
Message-ID: <237648.rc1229538189@nixpkgs.nixlore.dev>
In-Reply-To: <237648.patch.fabbfd646e67@nixpkgs.nixlore.dev>
References: <237648@nixpkgs.nixlore.dev> <237648.patch.fabbfd646e67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237648#discussion_r1229538189
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/bin.nix b/pkgs/development/python-modules/jaxlib/bin.nix
> @@ -123,7 +132,7 @@ buildPythonPackage rec {
>      ln -s ${cudatoolkit}/bin/ptxas $out/bin/ptxas
>    '';
>  
> -  pythonImportsCheck = [ "jaxlib" ];
> +  pythonImportsCheck = jaxlib.pythonImportsCheck;

```suggestion
  inherit (jaxlib) pythonImportsCheck;
```
