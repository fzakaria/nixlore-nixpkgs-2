From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxpanel: fix build by switching to gdk-pixbuf-xlib
Date: Wed, 09 Sep 2020 23:24:39 +0000
Message-ID: <97608.rc485975039@nixpkgs.nixlore.dev>
In-Reply-To: <97608.patch.5b49a74747b4@nixpkgs.nixlore.dev>
References: <97608@nixpkgs.nixlore.dev> <97608.patch.5b49a74747b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97608#discussion_r485975039
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lxde/core/lxpanel/default.nix b/pkgs/desktops/lxde/core/lxpanel/default.nix
> @@ -14,10 +14,17 @@ stdenv.mkDerivation rec {
> [...]
>    nativeBuildInputs = [ pkgconfig gettext m4 intltool libxmlxx ];
>    buildInputs = [
> -    keybinder gtk2 libX11 libfm libwnck libXmu libXpm cairo gdk-pixbuf
> +    keybinder gtk2 libX11 libfm libwnck libXmu libXpm cairo gdk-pixbuf gdk-pixbuf-xlib.dev
>      menu-cache lxmenu-data m4 wirelesstools
>    ] ++ stdenv.lib.optional supportAlsa alsaLib;
>  
> +  preConfigure = ''

Sorry, one last thing
```suggestion
 postPatch = ''
```
