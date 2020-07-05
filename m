From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nss: 3.52.1 -> 3.54
Date: Sun, 05 Jul 2020 18:05:43 +0000
Message-ID: <91746.rc449903610@nixpkgs.nixlore.dev>
In-Reply-To: <91746.rc449898866@nixpkgs.nixlore.dev>
References: <91746@nixpkgs.nixlore.dev> <91746.rc449898866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91746#discussion_r449903610
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nss/default.nix b/pkgs/development/libraries/nss/default.nix
> @@ -52,43 +58,33 @@ in stdenv.mkDerivation rec {
> [...]
> +      --target ${target} \
> +      -Dhost_arch=${host} \
> +      -Duse_system_zlib=1 \
> +      ${stdenv.lib.optionalString stdenv.isDarwin "--clang"} \
> +      ${stdenv.lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) "--disable-tests"}
> +  '';
> +
> +  NIX_CFLAGS_COMPILE = "-Wno-error -DNIX_NSS_LIBDIR=\"$(out)/lib/\"";

Well that was precisely my point — Nix does not care and neither does anything else, if I am not mistaken. Only thing that interpolates `$(foo)` syntax is `make` but `NIX_CFLAGS_COMPILE` runs behind almost everything’s back so unless I am missing something, literal `$(out)` would be passed to the compiler.
