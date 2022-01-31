From: "eddyb" <eddyb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: enable ozone via $NIXOS_OZONE_WL
Date: Mon, 31 Jan 2022 19:44:57 +0000
Message-ID: <147557.rc796008299@nixpkgs.nixlore.dev>
In-Reply-To: <147557.patch.b2eb5f62a7fd@nixpkgs.nixlore.dev>
References: <147557@nixpkgs.nixlore.dev> <147557.patch.b2eb5f62a7fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147557#discussion_r796008299
X-GitHub-Login: eddyb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/google-chrome/default.nix b/pkgs/applications/networking/browsers/google-chrome/default.nix
> @@ -142,8 +142,9 @@ in stdenv.mkDerivation {
>      makeWrapper "$out/share/google/$appname/google-$appname" "$exe" \
>        --prefix LD_LIBRARY_PATH : "$rpath" \
>        --prefix PATH            : "$binpath" \
> -      --prefix XDG_DATA_DIRS   : "$XDG_ICON_DIRS:$GSETTINGS_SCHEMAS_PATH:${addOpenGLRunpath.driverLink}/share" \
> -      --add-flags ${escapeShellArg commandLineArgs}
> +      --prefix XDG_DATA_DIRS   : "$XDG_ICON_DIRS:$GSETTINGS_SCHEMAS_PATH" \
> +      --add-flags ${escapeShellArg commandLineArgs} \
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--enable-features=UseOzonePlatform --ozone-platform=wayland}}"

`commandLineArgs` exists, might be better to use that?
