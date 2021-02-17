From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virt-manager: support building on darwin
Date: Wed, 17 Feb 2021 00:42:56 +0000
Message-ID: <113306.rc577239241@nixpkgs.nixlore.dev>
In-Reply-To: <113306.patch.b88422cc4d26@nixpkgs.nixlore.dev>
References: <113306@nixpkgs.nixlore.dev> <113306.patch.b88422cc4d26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113306#discussion_r577239241
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virt-manager/default.nix b/pkgs/applications/virtualization/virt-manager/default.nix
> @@ -26,10 +26,12 @@ python3Packages.buildPythonApplication rec {
> [...]
> -    libvirt-glib vte dconf gtk-vnc gnome3.adwaita-icon-theme avahi
> +    libvirt-glib dconf gnome3.adwaita-icon-theme avahi
>      gsettings-desktop-schemas libosinfo gtksourceview4
>      gobject-introspection # Temporary fix, see https://github.com/NixOS/nixpkgs/issues/56943
> -  ] ++ optional spiceSupport spice-gtk;
> +  ]
> +  ++ optional spiceSupport spice-gtk
> +  ++ optionals (!stdenv.isDarwin) [ gtk-vnc vte ];

```suggestion
  ] ++ optional spiceSupport spice-gtk
  ++ optionals (!stdenv.isDarwin) [ gtk-vnc vte ];
```
