From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnupg23: add variant for beta 2.3.3
Date: Tue, 09 Nov 2021 21:48:35 +0000
Message-ID: <121083.rc746072503@nixpkgs.nixlore.dev>
In-Reply-To: <121083.rc744388634@nixpkgs.nixlore.dev>
References: <121083@nixpkgs.nixlore.dev> <121083.rc744388634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121083#discussion_r746072503
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gnupg/23.nix b/pkgs/tools/security/gnupg/23.nix
> @@ -0,0 +1,103 @@
> +{ fetchurl, fetchpatch, lib, stdenv, pkg-config, libgcrypt, libassuan, libksba
> +, libgpg-error, libiconv, npth, gettext, texinfo, buildPackages
> +
> +# Each of the dependencies below are optional.
> +# Gnupg can be built without them at the cost of reduced functionality.
> +, guiSupport ? true, enableMinimal ? false
> +, adns ? null , bzip2 ? null , gnutls ? null , libusb1 ? null , openldap ? null
> +, tpm2-tss ? null

Please disable it with a boolean flag. Using ? null and null overrides is really error prone.
