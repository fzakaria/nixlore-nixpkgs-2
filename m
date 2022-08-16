From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaynotificationcenter: compile schema
Date: Tue, 16 Aug 2022 22:39:07 +0000
Message-ID: <186965.rc947304767@nixpkgs.nixlore.dev>
In-Reply-To: <186965.rc947244658@nixpkgs.nixlore.dev>
References: <186965@nixpkgs.nixlore.dev> <186965.rc947244658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186965#discussion_r947304767
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/swaynotificationcenter/default.nix b/pkgs/applications/misc/swaynotificationcenter/default.nix
> @@ -30,15 +35,55 @@ stdenv.mkDerivation rec {
> [...]
> -  buildInputs = [ dbus dbus-glib gdk-pixbuf glib gtk-layer-shell gtk3 json-glib libhandy librsvg ];
> +  # Requires python3 in nativeBuildInputs (broken in 0.6.3 -- but fixed on master)
> +  #postPatch = ''
> +  #  chmod +x build-aux/meson/postinstall.py
> +  #  patchShebangs build-aux/meson/postinstall.py
> +  #'';
> +
> +  # you won't need this in 0.6.4, see commented postPatch.

Wait. Shouldn't it have been `Remove past 0.6.3`? Sorry for that.
