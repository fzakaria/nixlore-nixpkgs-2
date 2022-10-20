From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] clutter: add darwin support
Date: Thu, 20 Oct 2022 23:39:06 +0000
Message-ID: <196849.rc1001218390@nixpkgs.nixlore.dev>
In-Reply-To: <196849.patch.bc0889b9e287@nixpkgs.nixlore.dev>
References: <196849@nixpkgs.nixlore.dev> <196849.patch.bc0889b9e287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196849#discussion_r1001218390
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cogl/default.nix b/pkgs/development/libraries/cogl/default.nix
> @@ -35,26 +36,32 @@ stdenv.mkDerivation rec {
> [...]
> -      glib gdk-pixbuf gobject-introspection wayland mesa
> -      libGL libXrandr libXfixes libXcomposite libXdamage
> -    ]
> -    ++ lib.optionals gstreamerSupport [ gst_all_1.gstreamer
> -                                               gst_all_1.gst-plugins-base ];
> +  propagatedBuildInputs = [
> +    glib gdk-pixbuf gobject-introspection
> +  ] ++ lib.optionals stdenv.isLinux [

As above.
