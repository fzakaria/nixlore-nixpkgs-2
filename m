From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {dockbarx,xfce.xfce4-dockbarx-plugin}: update and fixes
Date: Mon, 03 May 2021 15:27:18 +0000
Message-ID: <121433.rc625167249@nixpkgs.nixlore.dev>
In-Reply-To: <121433.patch.b945329a0cc3@nixpkgs.nixlore.dev>
References: <121433@nixpkgs.nixlore.dev> <121433.patch.b945329a0cc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121433#discussion_r625167249
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dockbarx/default.nix b/pkgs/applications/misc/dockbarx/default.nix
> @@ -1,40 +1,77 @@
> [...]
> +    substituteInPlace mate_panel_applet/dockbarx_mate_applet  --replace /usr/share/             $out/share/
>    '';
>  
> -  propagatedBuildInputs = (with python2Packages; [ pygtk pyxdg dbus-python pillow xlib ])
> -    ++ (with gnome2; [ gnome_python gnome_python_desktop ])
> -    ++ [ keybinder ];
> +  postInstall = ''
> +    ${glib.dev}/bin/glib-compile-schemas "$out/share/glib-2.0/schemas"

```suggestion
    glib-compile-schemas $out/share/glib-2.0/schemas
```

This should be in nativeBuildInputs.
