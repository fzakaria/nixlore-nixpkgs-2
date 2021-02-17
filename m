From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virt-manager: support building on darwin
Date: Wed, 17 Feb 2021 00:42:44 +0000
Message-ID: <113306.rc577239180@nixpkgs.nixlore.dev>
In-Reply-To: <113306.patch.b88422cc4d26@nixpkgs.nixlore.dev>
References: <113306@nixpkgs.nixlore.dev> <113306.patch.b88422cc4d26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113306#discussion_r577239180
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virt-manager/default.nix b/pkgs/applications/virtualization/virt-manager/default.nix
> @@ -1,9 +1,9 @@
> -{ lib, fetchurl, python3Packages, intltool, file
> +{ lib, stdenv, fetchurl, python3Packages, intltool, file
>  , wrapGAppsHook, gtk-vnc, vte, avahi, dconf
>  , gobject-introspection, libvirt-glib, system-libvirt
>  , gsettings-desktop-schemas, glib, libosinfo, gnome3
>  , gtksourceview4, docutils
> -, spiceSupport ? true, spice-gtk ? null
> +, spiceSupport ? !stdenv.isDarwin, spice-gtk ? null

```suggestion
, spiceSupport ? !stdenv.isDarwin, spice-gtk
```
