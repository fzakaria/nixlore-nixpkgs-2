From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaynotificationcenter: compile schema
Date: Tue, 16 Aug 2022 14:15:07 +0000
Message-ID: <186965.rc946834236@nixpkgs.nixlore.dev>
In-Reply-To: <186965.rc946820498@nixpkgs.nixlore.dev>
References: <186965@nixpkgs.nixlore.dev> <186965.rc946820498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186965#discussion_r946834236
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/swaynotificationcenter/default.nix b/pkgs/applications/misc/swaynotificationcenter/default.nix
> @@ -30,15 +32,43 @@ stdenv.mkDerivation rec {
> [...]
> +    librsvg
> +    # systemd # ends with broken permission
> +  ];
>  
> -  buildInputs = [ dbus dbus-glib gdk-pixbuf glib gtk-layer-shell gtk3 json-glib libhandy librsvg ];
> +  postInstall = ''
> +    glib-compile-schemas "$out"/share/glib-2.0/schemas
> +  '';

So, we have `build-aux/meson/postinstall.py` in the `0.6.3` tag, but the line `meson.add_install_script('build-aux/meson/postinstall.py')` it's only in `master`.
