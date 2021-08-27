From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.libiscsi: fix build
Date: Fri, 27 Aug 2021 23:07:14 +0000
Message-ID: <135903.rc697759259@nixpkgs.nixlore.dev>
In-Reply-To: <135903.patch.11c7c095410e@nixpkgs.nixlore.dev>
References: <135903@nixpkgs.nixlore.dev> <135903.patch.11c7c095410e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135903#discussion_r697759259
X-GitHub-Login: SuperSandro2000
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

```suggestion
  NIX_CFLAGS_COMPILE = lib.optional stdenv.hostPlatform.is32bit "-Wno-error=sign-compare";
```
