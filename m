From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.ibis-framework: 2.1.1 -> 3.0.2
Date: Sat, 30 Apr 2022 13:11:47 +0000
Message-ID: <170756.rc862354424@nixpkgs.nixlore.dev>
In-Reply-To: <170756.patch.95092c39941f@nixpkgs.nixlore.dev>
References: <170756@nixpkgs.nixlore.dev> <170756.patch.95092c39941f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170756#discussion_r862354424
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ibis-framework/default.nix b/pkgs/development/python-modules/ibis-framework/default.nix
> @@ -103,28 +113,14 @@ buildPythonPackage rec {
> [...]
> -    "ibis/backends/{${lib.concatStringsSep "," backends}}/tests"
> +    "--dist=loadgroup"
> +    "-m"
> +    "'${lib.concatStringsSep " or " backends} or core'"
>    ];
>  
> +  disabledTests = [ ];
> +

```suggestion
```
