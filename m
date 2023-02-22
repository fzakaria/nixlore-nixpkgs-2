From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Wed, 22 Feb 2023 06:24:52 +0000
Message-ID: <209870.rc1113884629@nixpkgs.nixlore.dev>
In-Reply-To: <209870.patch.7553d0fe2980@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.patch.7553d0fe2980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1113884629
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -319,14 +319,19 @@ stdenv.mkDerivation {
> [...]
>        # TODO(trofi): remove once gcc is fixed to move libraries to .lib output.
>        echo "-L${gccForLibs}/${optionalString (targetPlatform != hostPlatform) "/${targetPlatform.config}"}/lib" >> $out/nix-support/cc-ldflags
>      ''
> +    # this ensures that when clang passes -lgcc_s to lld (as it does
> +    # when building e.g. firefox), lld is able to find libgcc_s.so
> +    + lib.optionalString (gccForLibs?libgcc) ''
> +      echo "-L${gccForLibs.libgcc}/lib" >> $out/nix-support/cc-ldflags
> +    '')

For more context, see: https://github.com/NixOS/nixpkgs/commit/0411461d3c91c552d37c3a60d2c4f1f7658a6515#r101585670
