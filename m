From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] samba: fix cross-compilation
Date: Mon, 28 Jun 2021 15:09:42 +0000
Message-ID: <113263.rc659874732@nixpkgs.nixlore.dev>
In-Reply-To: <113263.rc659345105@nixpkgs.nixlore.dev>
References: <113263@nixpkgs.nixlore.dev> <113263.rc659345105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113263#discussion_r659874732
X-GitHub-Login: lopsided98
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

I'm not sure, I may have been trying to avoid rebuilding one of the native packages at one point. It appears that we can even avoid a special-casing cross-compilation at all, since the sysconfig fallback works for native builds as well. I would appreciate it if you could test `tdb` and `talloc` on darwin to make sure it works there too.
