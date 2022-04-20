From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: make stage3.{gmp,mpfr,mpc,isl} do what the comment says
Date: Wed, 20 Apr 2022 15:24:42 +0000
Message-ID: <169378.rc854271724@nixpkgs.nixlore.dev>
In-Reply-To: <169378.patch.02630180fad5@nixpkgs.nixlore.dev>
References: <169378@nixpkgs.nixlore.dev> <169378.patch.02630180fad5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169378#discussion_r854271724
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -343,6 +342,14 @@ in
> [...]
>  
> +      # force gmp to rebuild so we have the option of dynamically linking
> +      # libgmp without creating a reference path from:
> +      #   stage5.gcc -> stage4.coreutils -> stage3.glibc -> bootstrap
> +      gmp = super.gmp.override { stdenv = self.stdenv; };
> +
> +      # coreutils gets rebuilt both here and also in the final stage; we rename this one to avoid confusion
> +      coreutils = super.coreutils.overrideAttrs (a: a // { name = "coreutils-stage4"; });

The merge is unnecessary, as it's done by `overrideAttrs` already. Also `pname` not `name` should be touched here for correct results.

```suggestion
      coreutils = super.coreutils.overrideAttrs (_: { pname = "coreutils-stage4"; });
```
