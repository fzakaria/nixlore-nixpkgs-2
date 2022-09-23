From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron apps: fix wayland window decorations
Date: Fri, 23 Sep 2022 19:38:22 +0000
Message-ID: <192659.rc979011298@nixpkgs.nixlore.dev>
In-Reply-To: <192659.patch.aeaeca819d21@nixpkgs.nixlore.dev>
References: <192659@nixpkgs.nixlore.dev> <192659.patch.aeaeca819d21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192659#discussion_r979011298
X-GitHub-Login: SuperSandro2000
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

```suggestion
        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
```
This does not work? Maybe with auto detection we could remove the condition on NIXOS_OZONE_WL?
