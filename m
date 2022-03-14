From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapGAppsHook: use makeBinaryWrapper
Date: Mon, 14 Mar 2022 22:24:05 +0000
Message-ID: <164163.rc826428893@nixpkgs.nixlore.dev>
In-Reply-To: <164163@nixpkgs.nixlore.dev>
References: <164163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164163#discussion_r826428893
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/cd-dvd/ventoy-bin/default.nix b/pkgs/tools/cd-dvd/ventoy-bin/default.nix
> @@ -79,13 +79,13 @@ in stdenv.mkDerivation rec {
> [...]
> +                    --chdir "$VENTOY_PATH"
>      done
>    '' + lib.optionalString (withGtk3 || withQt5) ''
>      echo "${defaultGuiType}" > "$VENTOY_PATH/ventoy_gui_type"
>      makeWrapper "$VENTOY_PATH/VentoyGUI.$ARCH" "$out/bin/ventoy-gui" \
>                  --prefix PATH : "${lib.makeBinPath buildInputs}" \
> -                --run "cd '$VENTOY_PATH' || exit 1"
> +                --chdir "$VENTOY_PATH"

This previously relied upon runtime environment variable expansion of `$VENTOY_PATH`. This will now instead expand at build time.
