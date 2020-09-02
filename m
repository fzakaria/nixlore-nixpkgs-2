From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gts: Fix cross compilation
Date: Wed, 02 Sep 2020 14:49:48 +0000
Message-ID: <96906.rc482130025@nixpkgs.nixlore.dev>
In-Reply-To: <96906.rc481460809@nixpkgs.nixlore.dev>
References: <96906@nixpkgs.nixlore.dev> <96906.rc481460809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96906#discussion_r482130025
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gts/default.nix b/pkgs/development/libraries/gts/default.nix
> @@ -1,34 +1,65 @@
> [...]
> -      3D surfaces meshed with interconnected triangles.
> -    '';
> +    src = fetchurl {
> +      url = "mirror://sourceforge/gts/${name}-${version}.tar.gz";
> +      sha256 = "07mqx09jxh8cv9753y2d2jsv7wp8vjmrd7zcfpbrddz3wc9kx705";
> +    };
> +
> +    # glib needs to be in nativeBuildInputs in order for AM_PATH_GLIB_2_0

The macro itself is not the issue, it's the AC_TRY_RUN that is used by AM_PATH_GLIB_2_0 internally which will fail if not run in native context.
