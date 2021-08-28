From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.libiscsi: fix build
Date: Sat, 28 Aug 2021 08:59:57 +0000
Message-ID: <135903.rc697839970@nixpkgs.nixlore.dev>
In-Reply-To: <135903.rc697759259@nixpkgs.nixlore.dev>
References: <135903@nixpkgs.nixlore.dev> <135903.rc697759259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135903#discussion_r697839970
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libiscsi/default.nix b/pkgs/development/libraries/libiscsi/default.nix
> @@ -13,8 +13,13 @@ stdenv.mkDerivation rec {
> [...]
> +  # This can be removed after >=1.20.0, or if the build suceeds with
> +  # pie enabled (default on Musl).
> +  hardeningDisable = [ "pie" ];
> +
>    # This problem is gone on libiscsi master.
> -  NIX_CFLAGS_COMPILE = if stdenv.hostPlatform.is32bit then "-Wno-error=sign-compare" else null;
> +  NIX_CFLAGS_COMPILE =
> +    lib.optional stdenv.hostPlatform.is32bit "-Wno-error=sign-compare";

Why?
