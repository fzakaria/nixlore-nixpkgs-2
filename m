From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg: change generator "name" to "pname" & "version"
Date: Sat, 12 Jun 2021 11:55:10 +0000
Message-ID: <126372.rc650384493@nixpkgs.nixlore.dev>
In-Reply-To: <126372.rc648398769@nixpkgs.nixlore.dev>
References: <126372@nixpkgs.nixlore.dev> <126372.rc648398769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126372#discussion_r650384493
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
> @@ -71,7 +76,8 @@ lib.makeScope newScope (self: with self; {
>    }) {};
>  
>    fontadobe100dpi = callPackage ({ stdenv, pkg-config, fetchurl, bdftopcf, fontutil, mkfontscale }: stdenv.mkDerivation {
> -    name = "font-adobe-100dpi-1.0.3";
> +    pname = "font-adobe";
> +    version = "100dpi-1.0.3";

What about finding the part, that starts (and can end by) hyphen and only contains digits and dots.
everything before will be the package name. everything after (and including the match) would be the version.
this would change the version number of e.g. `fontadobe75dpi` from `75dpi-1.0.3` -> `1.0.3`. But I think this is desired.
and it could handle `-rc1` versions.
there would be problems with e.g. `example-2-3.4.2`, but currently there does not exist a package with this problem in xorg.
