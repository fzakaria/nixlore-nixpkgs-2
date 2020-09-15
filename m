From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-passwordsafe: init at 3.99.2
Date: Tue, 15 Sep 2020 17:40:19 +0000
Message-ID: <98044.rc488849961@nixpkgs.nixlore.dev>
In-Reply-To: <98044.rc488655941@nixpkgs.nixlore.dev>
References: <98044@nixpkgs.nixlore.dev> <98044.rc488655941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98044#discussion_r488849961
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/passwordsafe/default.nix b/pkgs/applications/misc/passwordsafe/default.nix
> @@ -0,0 +1,65 @@
> +{ stdenv, meson, ninja, pkg-config, gettext, fetchFromGitLab
> +, python3, libhandy, libpwquality
> +, wrapGAppsHook, gtk3, glib, gobject-introspection
> +, desktop-file-utils, appstream-glib, gnome3 }:
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "passwordsafe";
> +  version = "3.99.2";

There are 3 other commits to that file after the 3.22.0 tag, so it cant be applied trivially, but anyways I tried with this patch, and it builds, but when I try to open a db it freezes and I have to kill -9 it
https://github.com/mvnetbiz/nixpkgs/blob/gnome-passwordsafe-3-22/pkgs/applications/misc/gnome-passwordsafe/meson.build.patch
