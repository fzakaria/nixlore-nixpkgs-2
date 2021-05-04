From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {dockbarx,xfce.xfce4-dockbarx-plugin}: update and fixes
Date: Tue, 04 May 2021 12:13:47 +0000
Message-ID: <121433.rc625729046@nixpkgs.nixlore.dev>
In-Reply-To: <121433.rc625167249@nixpkgs.nixlore.dev>
References: <121433@nixpkgs.nixlore.dev> <121433.rc625167249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121433#discussion_r625729046
X-GitHub-Login: romildo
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

Done.
