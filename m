From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libappindicator: 12.10.0 -> 12.10.1.201020200706.1
Date: Tue, 25 Aug 2020 20:33:16 +0000
Message-ID: <96296.rc476720156@nixpkgs.nixlore.dev>
In-Reply-To: <96296.rc476714234@nixpkgs.nixlore.dev>
References: <96296@nixpkgs.nixlore.dev> <96296.rc476714234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96296#discussion_r476720156
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libappindicator/default.nix b/pkgs/development/libraries/libappindicator/default.nix
> @@ -1,32 +1,41 @@
> [...]
> +  sourceRoot = "~indicator-applet-developers/libappindicator/trunk";
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    autoreconfHook
> +    vala
> +    gobject-introspection
> +    gnome2.gtkdoc # couldn't find a gnome3.gtkdoc related tool

without it, you will get:
```
checking for gtk-doc >= 1.0...
  testing gtkdocize... not found.
***Error***: You must have gtk-doc >= 1.0 installed
  to build libappindicator.  Download the appropriate package for
  from your distribution or get the source tarball at
    http://ftp.gnome.org/pub/GNOME/sources/gtk-doc/
```
