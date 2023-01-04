From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/linux/default.nix: add gcc rebuild during bootstrap
Date: Wed, 04 Jan 2023 17:30:41 +0000
Message-ID: <209063.rc1061726521@nixpkgs.nixlore.dev>
In-Reply-To: <209063.patch.03da08b24d68@nixpkgs.nixlore.dev>
References: <209063@nixpkgs.nixlore.dev> <209063.patch.03da08b24d68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209063#discussion_r1061726521
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -468,15 +511,7 @@ in
> [...]
> -  # - gcc: from nixpkgs, built by bootstrapFiles toolchain. Can assume
> -  #        it has almost no code from bootstrapTools as gcc bootstraps
> -  #        internally. The only exceptions are crt files from glibc
> -  #        built by bootstrapTools used to link executables and libraries,
> -  #        and the bootstrapTools-built, statically-linked
> -  #        lib{mpfr,mpc,gmp,isl}.a which are linked into the final gcc
> -  #        (see commit cfde88976ba4cddd01b1bb28b40afd12ea93a11d).
> +  # - coreutils, binutils, glibc, gcc: from nixpkgs, built by bootstrapFiles toolchain

Should be "built by nixpkgs toolchain" probably?
