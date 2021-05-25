From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] gnomeExtensions: Some more cleanup
Date: Tue, 25 May 2021 16:58:06 +0000
Message-ID: <124315.rc638990168@nixpkgs.nixlore.dev>
In-Reply-To: <124315.rc638361661@nixpkgs.nixlore.dev>
References: <124315@nixpkgs.nixlore.dev> <124315.rc638361661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124315#discussion_r638990168
X-GitHub-Login: piegamesde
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

Middle ground: I'd like to keep the `pname` the same, but I'd be fine with renaming the attribute name of the extensions (pname is almost worthless anyways).

The most promising approach at implementing this would be to key all manually packaged extensions with their UUID as well, so that I can first do the merge/override, and then give them proper names.
