From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gts: Fix cross compilation
Date: Tue, 01 Sep 2020 22:11:47 +0000
Message-ID: <96906.rc481460809@nixpkgs.nixlore.dev>
In-Reply-To: <96906.patch.b935375becd5@nixpkgs.nixlore.dev>
References: <96906@nixpkgs.nixlore.dev> <96906.patch.b935375becd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96906#discussion_r481460809
X-GitHub-Login: jtojnar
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

This is suspicious, I would expect  the macros to be picked up just like pkg-config files are.
