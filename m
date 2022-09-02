From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lots of cross fixes
Date: Fri, 02 Sep 2022 17:30:37 +0000
Message-ID: <189397.rc961884476@nixpkgs.nixlore.dev>
In-Reply-To: <189397.rc961866087@nixpkgs.nixlore.dev>
References: <189397@nixpkgs.nixlore.dev> <189397.rc961866087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189397#discussion_r961884476
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtkmm/3.x.nix b/pkgs/development/libraries/gtkmm/3.x.nix
> @@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
>  
>    outputs = [ "out" "dev" ];
>  
> -  nativeBuildInputs = [ pkg-config meson ninja python3 ];
> +  nativeBuildInputs = [ pkg-config meson ninja python3 glib gdk-pixbuf ];

not suspect

```
gtkmm-aarch64-unknown-linux-gnu> FAILED: demos/gtk-demo/demo-resources.c
gtkmm-aarch64-unknown-linux-gnu> /nix/store/f9fbghzfw6xdy87bh212pwnc03n9mlrw-glib-2.72.3-dev/bin/glib-compile-resources ../demos/gtk-demo/dem
o.gresource.xml --sourcedir /build/gtkmm-3.24.6/demos/gtk-demo --sourcedir ../demos/gtk-demo --internal --generate --target demos/gtk-demo/de
mo-resources.c --dependency-file demos/gtk-demo/demo-resources.c.d
gtkmm-aarch64-unknown-linux-gnu> ../demos/gtk-demo/demo.gresource.xml: to-pixdata preprocessing requested, but GDK_PIXBUF_PIXDATA is not set,
 and gdk-pixbuf-pixdata is not in PATH.
 ```
