From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: make stage3.{gmp,mpfr,mpc,isl} do what the comment says
Date: Sun, 03 Jul 2022 02:55:50 +0000
Message-ID: <169378.rc912422838@nixpkgs.nixlore.dev>
In-Reply-To: <169378.rc912333246@nixpkgs.nixlore.dev>
References: <169378@nixpkgs.nixlore.dev> <169378.rc912333246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169378#discussion_r912422838
X-GitHub-Login: ghost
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

I figured out the reason.  We should still revert the commit (i.e. we should merge #179961).

I will explain in more detail tomorrow.
