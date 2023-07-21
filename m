From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libavif: build gdk-pixbuf loader and thumbnailer
Date: Fri, 21 Jul 2023 21:44:51 +0000
Message-ID: <244723.rc1271130835@nixpkgs.nixlore.dev>
In-Reply-To: <244723.patch.a38770bd6911@nixpkgs.nixlore.dev>
References: <244723@nixpkgs.nixlore.dev> <244723.patch.a38770bd6911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244723#discussion_r1271130835
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdk-pixbuf/default.nix b/pkgs/development/libraries/gdk-pixbuf/default.nix
> @@ -143,8 +143,9 @@ stdenv.mkDerivation (finalAttrs: {
>        pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
>      };
>  
> -    # gdk_pixbuf_moduledir variable from gdk-pixbuf-2.0.pc
> -    moduleDir = "lib/gdk-pixbuf-2.0/2.10.0/loaders";
> +    # gdk_pixbuf_binarydir and gdk_pixbuf_moduledir variables from gdk-pixbuf-2.0.pc
> +    binaryDir = "lib/gdk-pixbuf-2.0/2.10.0";
> +    moduleDir = "${binaryDir}/loaders";

Maybe use `finalAttrs.passthru.binaryDir` to avoid references that will not update with `overrideAttrs`.
