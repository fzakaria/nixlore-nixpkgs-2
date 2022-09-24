From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron apps: fix wayland window decorations
Date: Sat, 24 Sep 2022 04:31:55 +0000
Message-ID: <192659.rc979152241@nixpkgs.nixlore.dev>
In-Reply-To: <192659.rc979011298@nixpkgs.nixlore.dev>
References: <192659@nixpkgs.nixlore.dev> <192659.rc979011298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192659#discussion_r979152241
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
> @@ -109,7 +109,7 @@ let
>        gappsWrapperArgs+=(
>          # Add gio to PATH so that moving files to the trash works when not using a desktop environment
>          --prefix PATH : ${glib.bin}/bin
> -        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--enable-features=UseOzonePlatform --ozone-platform=wayland}}"
> +        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-features=WaylandWindowDecorations}}"

I _believe_ I read somewhere that `auto` is eventually going to be enabled on some Electron release so I'd prefer that if verified but I don't see anything wrong here.
