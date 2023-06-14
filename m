From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unxip: init at 2.1
Date: Wed, 14 Jun 2023 13:59:34 +0000
Message-ID: <230390.rc1229670148@nixpkgs.nixlore.dev>
In-Reply-To: <230390.patch.2b7e4c0a0d1f@nixpkgs.nixlore.dev>
References: <230390@nixpkgs.nixlore.dev> <230390.patch.2b7e4c0a0d1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230390#discussion_r1229670148
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/apple_sdk.nix b/pkgs/os-specific/darwin/apple-sdk-11.0/apple_sdk.nix
> @@ -246,6 +248,14 @@ in rec {
> [...]
>          '';
>        });
> +
> +      Compression = lib.overrideDerivation super.Compression (drv: {
> +        installPhase = drv.installPhase + ''
> +          # Our libSystem derivation contains headers for this, but no tbds.
> +          # To prevent a larger rebuild, package it here for now.
> +          cp ${MacOSX-SDK}/usr/lib/libcompression.tbd $out/lib/

We are having a large rebuild now anyway so could we drop this?
