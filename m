From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages.cudnn: migrate to redist cuda, fix missing zlib
Date: Sat, 16 Apr 2022 20:10:22 +0000
Message-ID: <168748.rc851666597@nixpkgs.nixlore.dev>
In-Reply-To: <168748.patch.3e3e1e26b144@nixpkgs.nixlore.dev>
References: <168748@nixpkgs.nixlore.dev> <168748.patch.3e3e1e26b144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168748#discussion_r851666597
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/generic.nix b/pkgs/development/libraries/science/math/cudnn/generic.nix
> @@ -1,8 +1,14 @@
> [...]
>  , lib
> -, cudatoolkit
> +, zlib
> +, useCudatoolkitRunfile ? false
> +, cudaVersion
> +, cudaMajorVersion
> +, cudatoolkit # if cuda>=11: only used for .cc
> +, libcublas ? null # cuda <11 doesn't ship redist packages

```suggestion
, libcublas # cuda <11 doesn't ship redist packages
```
