From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add LTS version of GnuPG and update libgcrypt to latest LTS version
Date: Thu, 13 Apr 2023 10:12:54 +0000
Message-ID: <215109.rc1165316631@nixpkgs.nixlore.dev>
In-Reply-To: <215109.rc1165215046@nixpkgs.nixlore.dev>
References: <215109@nixpkgs.nixlore.dev> <215109.rc1165215046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215109#discussion_r1165316631
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gnupg/22.nix b/pkgs/tools/security/gnupg/22.nix
> @@ -0,0 +1,110 @@
> [...]
> +, gettext, libassuan, libgcrypt, libgpg-error, libiconv, libksba, npth
> +, adns, bzip2, gnutls, libusb1, openldap, readline, sqlite, zlib
> +, enableMinimal ? false
> +, withPcsc ? !enableMinimal, pcsclite
> +, guiSupport ? stdenv.isDarwin, pinentry
> +}:
> +
> +with lib;

> with lib should not be over the entire file

I think it's a left over from the copy pasted nix files, but indeed they all shouldn't use `with lib;` like this.
