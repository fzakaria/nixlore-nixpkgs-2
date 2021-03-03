From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.sfepy: 2019.4 -> 2020.4
Date: Wed, 03 Mar 2021 23:51:35 +0000
Message-ID: <114501.rc586898631@nixpkgs.nixlore.dev>
In-Reply-To: <114501.patch.28360094d87a@nixpkgs.nixlore.dev>
References: <114501@nixpkgs.nixlore.dev> <114501.patch.28360094d87a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114501#discussion_r586898631
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sfepy/default.nix b/pkgs/development/python-modules/sfepy/default.nix
> @@ -9,15 +9,21 @@
> [...]
>  }:
>  
>  buildPythonPackage rec {
> -  name = "sfepy_${version}";
> -  version = "2019.4";
> +  name = "sfepy";
> +  version = "2020.4";
> +  disabled = !pythonAtLeast "3.8";

```suggestion
  disabled = pythonOlder "3.8";
```
