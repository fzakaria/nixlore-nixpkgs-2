From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] gnomeExtensions: Some more cleanup
Date: Tue, 25 May 2021 17:07:19 +0000
Message-ID: <124315.rc638996981@nixpkgs.nixlore.dev>
In-Reply-To: <124315.rc638361661@nixpkgs.nixlore.dev>
References: <124315@nixpkgs.nixlore.dev> <124315.rc638361661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124315#discussion_r638996981
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/no-title-bar-forked/default.nix b/pkgs/desktops/gnome/extensions/no-title-bar-forked/default.nix
> @@ -1,7 +1,7 @@
>  { lib, stdenv, fetchFromGitHub, substituteAll, glib, gettext, xorg }:
>  
>  stdenv.mkDerivation rec {
> -  pname = "gnome-shell-extension-no-title-bar";
> +  pname = "gnome-shell-extension-no-title-bar-forked";

`pname` is what Repology uses so we should keep it somewhat canonical and reasonable.

I would say the easiest would be adding a section for changing bad slugs in `extensionRenames.nix`. But adding detection of duplicates based on UUID would be useful when people add a new manually packaged extension so that they choose a correct name.
