From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: make stage3.{gmp,mpfr,mpc,isl} do what the comment says
Date: Sat, 02 Jul 2022 07:33:55 +0000
Message-ID: <169378.rc912333246@nixpkgs.nixlore.dev>
In-Reply-To: <169378.patch.02630180fad5@nixpkgs.nixlore.dev>
References: <169378@nixpkgs.nixlore.dev> <169378.patch.02630180fad5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169378#discussion_r912333246
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -347,6 +350,14 @@ in
> [...]
>        };
>  
> +      # force gmp to rebuild so we have the option of dynamically linking
> +      # libgmp without creating a reference path from:
> +      #   stage5.gcc -> stage4.coreutils -> stage3.glibc -> bootstrap
> +      gmp = lib.makeOverridable (super.gmp.override { stdenv = self.stdenv; }).overrideAttrs (a: { pname = "${a.pname}-stage4"; });
> +
> +      # coreutils gets rebuilt both here and also in the final stage; we rename this one to avoid confusion

I think it's not true that it gets rebuilt in the final stage.
