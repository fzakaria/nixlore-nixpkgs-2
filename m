From: "SiliconWolley" <SiliconWolley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Add_Touch=C3=A9?=
Date: Sat, 02 Nov 2024 23:11:18 +0000
Message-ID: <212065.c2453221005@nixpkgs.nixlore.dev>
In-Reply-To: <212065@nixpkgs.nixlore.dev>
References: <212065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212065#issuecomment-2453221005
X-GitHub-Login: SiliconWolley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can build with this bad piece of code (i have tried stuff without understanding, i haven't cleaned it)
> 
> ```nix
> ...
> buildNpmPackage rec {
>   pname = "touche";
>   version = "2.0.11";
> ...
>   nativeBuildInputs = [
>     meson ninja  gjs gobject-introspection  gsettings-desktop-schemas
>     desktop-file-utils appstream-glib pkg-config cmake xorg.libX11
>     python3  gettext glib glib.dev gtk4 gtk3 gdk-pixbuf
>     wrapGAppsHook adw-gtk3 adwaita-qt
>   ];
> 
>   buildInputs = [
>     adwaita-qt adw-gtk3 gnome.adwaita-icon-theme systemd  libinput
>     pugixml gettext cairo gtk4 gjs glib webkitgtk glib.dev gtk3
>     gtk3-x11 pcre xorg.libX11  python3
>   ] ++ (with xorg; [ libX11 libXtst libXrandr libXi libXdmcp libpthreadstubs libxcb ]);
> ...
> }
> ```
> 
> Then execute the program
> 
> ```shell
> com.github.joseexposito.touche
> ```
> 
> But crash with
> 
> ```
> (com.github.joseexposito.touche:2106459): Gjs-CRITICAL **: 19:26:56.837: JS ERROR: Error: Requiring Adw, version none: Typelib file for namespace 'Adw' (any version) not found
> ...
> ```
> 
> I give up
> 
> I hope someone more competent than me will succeed

Hey, I just quickly tested your code and I got it working! To fix the `Adw` issue I only needed to add `libadwaita` to the build inputs.
The issue I'm now tackling is that after getting it running it can't find the `touchegg` installation. Will circle back if I figure anything out.

---

**UPDATE:** For anyone making a proper implementation, `touche` determines if `touchegg` is installed by checking if a **valid** system config file `touchegg/touchegg.conf` exists in one of `$XDG_CONFIG_DIRS` ([relevant touche code](https://github.com/JoseExposito/touche/blob/686477041c14d0f00c0d3449d98e91d228c3d100/src/app-window.js#L59))
I copied the default `touchegg` config from my Nix store to `/etc/xdg/touchegg/`, after which `touchegg` started working correctly and was able to create a user config in `~/.config/touchegg/touchegg.conf`. Note: creating an empty file at `/etc/xdg/touchegg/touchegg.conf` caused `touche` to error out.
I only wanted to test `touche` out, so I won’t be doing any further work on it and will be deleting it from my setup. Hopefully, this helps others get it working!
