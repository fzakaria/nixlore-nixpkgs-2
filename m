From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.extensions.smbclient: init at 1.0.4
Date: Mon, 01 Feb 2021 02:45:16 +0000
Message-ID: <111515.rc567535465@nixpkgs.nixlore.dev>
In-Reply-To: <111515.rc567532263@nixpkgs.nixlore.dev>
References: <111515@nixpkgs.nixlore.dev> <111515.rc567532263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111515#discussion_r567535465
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/smbclient/default.nix b/pkgs/development/php-packages/smbclient/default.nix
> @@ -0,0 +1,13 @@
> +{ buildPecl, lib, pkgs }:
> +buildPecl {
> +  pname = "smbclient";
> +  version = "1.0.4";
> +  sha256 = "07p72m5kbdyp3r1mfxhiayzdvymhc8afwcxa9s86m96sxbmlbbp8";
> +
> +  LIBSMBCLIENT_INCDIR = "${pkgs.samba.dev}/include/samba-4.0";

The package seems to use some ancient macros. Ideally it would switch to pkg-config.

And it seems our @bachp has been also looking into this: https://github.com/eduardok/libsmbclient-php/pull/66
