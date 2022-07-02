From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: make stage3.{gmp,mpfr,mpc,isl} do what the comment says
Date: Sat, 02 Jul 2022 22:45:11 +0000
Message-ID: <169378.rc912407295@nixpkgs.nixlore.dev>
In-Reply-To: <169378.rc912333246@nixpkgs.nixlore.dev>
References: <169378@nixpkgs.nixlore.dev> <169378.rc912333246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169378#discussion_r912407295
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

You are correct.

I'm unable to reproduce the situation I was experiencing two months ago, where coreutils was getting built twice.

Unfortunately I don't have much more time today, so I think the best course of action is to simply revert the commit that added the `"-stage4"` marker.  If it is still necessary (which seems unlikely) I will resubmit it as a standalone PR.  I'll have more time to look at this tomorrow morning.

I'm starting to suspect that the problem may have been caused by my own site-specific overlays, which have changed a lot in the last two months.  I maintain them as extra commits on top of `nixpkgs/master` with frequent rebasing, so I don't have a version history for them.  I need to start keeping one.
