From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/linux/default.nix: add gcc rebuild during bootstrap
Date: Thu, 05 Jan 2023 23:26:22 +0000
Message-ID: <209063.rc1062978625@nixpkgs.nixlore.dev>
In-Reply-To: <209063.rc1062977802@nixpkgs.nixlore.dev>
References: <209063@nixpkgs.nixlore.dev> <209063.rc1062977802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209063#discussion_r1062978625
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -284,21 +282,63 @@ in
> [...]
> +        patchelf perl texinfo xz;
> +
> +      ${localSystem.libc} = getLibc prevStage;
> +
> +      gcc-unwrapped =
> +        let makeStaticLibrariesAndMark = pkg:
> +              lib.makeOverridable (pkg.override { stdenv = self.makeStaticLibraries self.stdenv; })
> +                .overrideAttrs (a: { pname = "${a.pname}-stage2"; });

FWIW this is one of the reasons why we *don't* build gcc twice.  Everything depends on gcc, so an extra rebuild of gcc means an extra rebuild of all of its dependencies.

I think avoiding this mass-rebuild may have been the motivation for the `lib{mpfr,mpc,gmp,isl}.a` hack, which has been part of `stdenv` for over a decade.
