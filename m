From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] clutter: add darwin support
Date: Tue, 01 Nov 2022 01:20:06 +0000
Message-ID: <196849.rc1009993456@nixpkgs.nixlore.dev>
In-Reply-To: <196849.rc1009953513@nixpkgs.nixlore.dev>
References: <196849@nixpkgs.nixlore.dev> <196849.rc1009953513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196849#discussion_r1009993456
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cogl/default.nix b/pkgs/development/libraries/cogl/default.nix
> @@ -35,26 +55,47 @@ stdenv.mkDerivation rec {
> [...]
>    # especially not gobject-introspection
> -  propagatedBuildInputs = with xorg; [
> -      glib gdk-pixbuf gobject-introspection wayland mesa
> -      libGL libXrandr libXfixes libXcomposite libXdamage
> -    ]
> -    ++ lib.optionals gstreamerSupport [ gst_all_1.gstreamer
> -                                               gst_all_1.gst-plugins-base ];
> +  propagatedBuildInputs = [

I think the only one I can remove without massive changes is `gobject-introspection`. Mainly,

- the `lib.optionals stdenv.isLinux` should be propagated by `cogl`, and,
- the `gst_all_1` ones should _at least_ be propagated by `clutter-gtk`.

For the others, i.e. `glib` and `gdk-pixbuf`, they should either be propagated by `clutter` or be included in all the packages having `clutter` as dependency, and this includes the whole Cinnamon desktop...
