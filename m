From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kikit and kicad package set
Date: Tue, 19 Sep 2023 07:19:35 +0000
Message-ID: <249464.rc1329679355@nixpkgs.nixlore.dev>
In-Reply-To: <249464.rc1305965881@nixpkgs.nixlore.dev>
References: <249464@nixpkgs.nixlore.dev> <249464.rc1305965881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249464#discussion_r1329679355
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kikit/shapely/default.nix b/pkgs/development/python-modules/kikit/shapely/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  GEOS_LIBRARY_PATH = "${geos}/lib/libgeos_c${stdenv.hostPlatform.extensions.sharedLibrary}";
> +
> +  patches = [
> +    # Patch to search form GOES .so/.dylib files in a Nix-aware way
> +    (substituteAll {
> +      src = ./library-paths.patch;
> +      libgeos_c = GEOS_LIBRARY_PATH;
> +      libc = lib.optionalString (!stdenv.isDarwin) "${stdenv.cc.libc}/lib/libc${stdenv.hostPlatform.extensions.sharedLibrary}.6";

Marking this resolved. We didn't write this code, but it seems to work, and we'd rather not touch this old code.

Please reopen if you have a suggestion for how to get our hands on an old version of shapely.
