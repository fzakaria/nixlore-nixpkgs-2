From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add pname into python-modules/mxnet
Date: Sun, 21 Mar 2021 23:25:54 +0000
Message-ID: <117101.rc598355625@nixpkgs.nixlore.dev>
In-Reply-To: <117101.patch.c797e205b325@nixpkgs.nixlore.dev>
References: <117101@nixpkgs.nixlore.dev> <117101.patch.c797e205b325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117101#discussion_r598355625
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mxnet/default.nix b/pkgs/development/python-modules/mxnet/default.nix
> @@ -9,7 +9,7 @@
>  }:
>  
>  buildPythonPackage {
> -  inherit (pkgs.mxnet) name version src meta;
> +  inherit (pkgs.mxnet) name pname version src meta;

```suggestion
  inherit (pkgs.mxnet) pname version src meta;
```

otherwise we overwrite name possible with unexpected results if we have change the version to something else.
