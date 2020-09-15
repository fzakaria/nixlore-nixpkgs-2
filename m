From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-passwordsafe: init at 3.99.2
Date: Tue, 15 Sep 2020 14:42:36 +0000
Message-ID: <98044.rc488724352@nixpkgs.nixlore.dev>
In-Reply-To: <98044.rc488655941@nixpkgs.nixlore.dev>
References: <98044@nixpkgs.nixlore.dev> <98044.rc488655941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98044#discussion_r488724352
X-GitHub-Login: worldofpeace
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

It seems that in latest version there's support implemented for newer versions of pykeepass
```
3.99.1
* Updated to pykeepass 3.2

3.99
* Implemented compatibility for pykeepass 3.1
```

It does appear this is a pre-release from looking at other releases (they follow the standard gnome owned pattern). But I'm confused by the implications from the version this will ship in `4.0`?
