From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixman: fixing aarch64-darwin build
Date: Tue, 08 Nov 2022 11:07:42 +0000
Message-ID: <200156.rc1016475100@nixpkgs.nixlore.dev>
In-Reply-To: <200156.rc1016471613@nixpkgs.nixlore.dev>
References: <200156@nixpkgs.nixlore.dev> <200156.rc1016471613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200156#discussion_r1016475100
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19291,7 +19291,13 @@ with pkgs;
> [...]
>    atkmm_2_36 = callPackage ../development/libraries/atkmm/2.36.nix { };
>  
> -  pixman = callPackage ../development/libraries/pixman { };
> +  pixman = callPackage ../development/libraries/pixman (
> +    # https://gitlab.freedesktop.org/pixman/pixman/-/issues/46
> +    lib.optionalAttrs stdenv.hostPlatform.isAarch64 {
> +      # Just gccStdenv won't work, as on aarch64-darwin it still uses clang's assembler.
> +      stdenv = stdenv.override { cc = buildPackages.gcc; };

Hmm right, thanks.  Sounds better than the more complex variant I wrote in the meantime.
EDIT: but both fail anyway.
