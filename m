From: "r0hit05" <r0hit05@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kikit and kicad package set
Date: Mon, 28 Aug 2023 06:47:38 +0000
Message-ID: <249464.rc1306981180@nixpkgs.nixlore.dev>
In-Reply-To: <249464.rc1305965881@nixpkgs.nixlore.dev>
References: <249464@nixpkgs.nixlore.dev> <249464.rc1305965881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249464#discussion_r1306981180
X-GitHub-Login: r0hit05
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

We copied this file from an old version of nixpkgs. See [this](https://github.com/NixOS/nixpkgs/pull/249464/files/38a7f42312ad59e7604dc1ed01ebc1acaf59849c#r1306964847).
