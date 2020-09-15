From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-passwordsafe: init at 3.99.2
Date: Tue, 15 Sep 2020 15:44:29 +0000
Message-ID: <98044.rc488771697@nixpkgs.nixlore.dev>
In-Reply-To: <98044.rc488655941@nixpkgs.nixlore.dev>
References: <98044@nixpkgs.nixlore.dev> <98044.rc488655941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98044#discussion_r488771697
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

This is also broken for nix in the 3.32.0 release, we would have to patch it, not sure if that has any bearing
https://gitlab.gnome.org/World/PasswordSafe/-/blob/3.32.0/meson.build#L31-40
