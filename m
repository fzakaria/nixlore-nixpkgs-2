From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] samba: fix cross-compilation
Date: Sun, 27 Jun 2021 16:23:27 +0000
Message-ID: <113263.rc659345105@nixpkgs.nixlore.dev>
In-Reply-To: <113263.patch.d798074f0388@nixpkgs.nixlore.dev>
References: <113263@nixpkgs.nixlore.dev> <113263.patch.d798074f0388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113263#discussion_r659345105
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tdb/default.nix b/pkgs/development/libraries/tdb/default.nix
> @@ -50,4 +51,9 @@ stdenv.mkDerivation rec {
> [...]
>      platforms = platforms.all;
>    };
> -}
> +} // lib.optionalAttrs (stdenv.hostPlatform != stdenv.buildPlatform) {
> +  # python-config from build Python gives incorrect values when cross-compiling.
> +  # If python-config is not found, the build falls back to using the sysconfig
> +  # module, which works correctly when cross-compiling.
> +  PYTHON_CONFIG = "/invalid";

Why not use optionalString?
