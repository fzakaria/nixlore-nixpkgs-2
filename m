From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.slither-analyzer: 0.6.14 -> 0.7.0
Date: Thu, 07 Jan 2021 13:25:58 +0000
Message-ID: <108610.rc553325078@nixpkgs.nixlore.dev>
In-Reply-To: <108610.patch.20545ee13618@nixpkgs.nixlore.dev>
References: <108610@nixpkgs.nixlore.dev> <108610.patch.20545ee13618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108610#discussion_r553325078
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crytic-compile/default.nix b/pkgs/development/python-modules/crytic-compile/default.nix
> @@ -2,10 +2,14 @@
> [...]
>    pname = "crytic-compile";
> -  version = "0.1.9";
> +  version = "0.1.12";
>  
>    disabled = pythonOlder "3.6";
>  
> +  patchPhase = ''
> +    substituteInPlace setup.py --replace 'version="0.1.9",' 'version="0.1.12",'

```suggestion
    substituteInPlace setup.py --replace 'version="0.1.9",' 'version="${version}",'
```
