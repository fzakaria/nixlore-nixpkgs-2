From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: enable ozone via $NIXOS_OZONE_WL
Date: Thu, 20 Jan 2022 18:52:14 +0000
Message-ID: <147557.rc789061392@nixpkgs.nixlore.dev>
In-Reply-To: <147557.patch.b2eb5f62a7fd@nixpkgs.nixlore.dev>
References: <147557@nixpkgs.nixlore.dev> <147557.patch.b2eb5f62a7fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147557#discussion_r789061392
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
> @@ -108,6 +108,7 @@ let
>        gappsWrapperArgs+=(
>          # Add gio to PATH so that moving files to the trash works when not using a desktop environment
>          --prefix PATH : ${glib.bin}/bin
> +        --add-flags "\''${NIXOS_OZONE:+\''${WAYLAND_DISPLAY:+--enable-features=UseOzonePlatform --ozone-platform=$NIXOS_OZONE}}"

I'd suggest we drop `$WAYLAND_DISPLAY`. `$NIXOS_OZONE` can be set to X11, etc. as well and I'd say that option should force that platform and it's fine if it doesn't work due to `$WAYLAND_DISPLAY` not being set (that's the fault of the user then for not using a Wayland compositor, etc.).

Also: To make such changes easier and avoid redundancy: It might make sense to a Nixpkgs library function for this (although, unfortunately, we might not have something like this yet so it might be tricky to find the right place for it) or extend the makeWrapper with a flag like `--add-chromium-ozone-wrapper` (but that should cause a mass-rebuild which we probably want to avoid - plus it might "bloat" that program). Anyway, just an idea/suggestion, feel free to ignore that part if it's more effort (I haven't looked into it).
