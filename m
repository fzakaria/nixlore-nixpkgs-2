From: "eddyb" <eddyb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: enable ozone via $NIXOS_OZONE_WL
Date: Mon, 31 Jan 2022 19:51:03 +0000
Message-ID: <147557.rc796012491@nixpkgs.nixlore.dev>
In-Reply-To: <147557.rc796008299@nixpkgs.nixlore.dev>
References: <147557@nixpkgs.nixlore.dev> <147557.rc796008299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147557#discussion_r796012491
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

This one is weird, and I guess it might explain why it's not broken (IIUC one of the comments).
It only seems to need `escapeShellArg` once for `commandLineArgs` instead of twice, is there a second escaping elsewhere?

~~The only difference I can see is this is in `installPhase` but `chromium` is in `buildCommand`?~~ (**EDIT**: it was `eval`)
