From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xdg-utils,nixos/xdg/portal: implement workaround for opening programs from FHS envs or wrappers reliably
Date: Sat, 22 Oct 2022 02:09:39 +0000
Message-ID: <197118.rc1002301464@nixpkgs.nixlore.dev>
In-Reply-To: <197118.rc1002228117@nixpkgs.nixlore.dev>
References: <197118@nixpkgs.nixlore.dev> <197118.rc1002228117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197118#discussion_r1002301464
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xdg-utils/default.nix b/pkgs/tools/X11/xdg-utils/default.nix
> @@ -1,7 +1,9 @@
>  { lib, stdenv, fetchFromGitLab, fetchFromGitHub
>  , file, libxslt, docbook_xml_dtd_412, docbook_xsl, xmlto
>  , w3m, gnugrep, gnused, coreutils, xset, perlPackages
> -, mimiSupport ? false, gawk }:
> +, mimiSupport ? false, gawk
> +, glib
> +, withPortalPatch ? true }:

Oh, I thought we had a `programs.xdg-open` or something where you could simply configure the package but we don't.
