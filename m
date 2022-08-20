From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Launch GameScope/Steam session from Display Manager
Date: Sat, 20 Aug 2022 02:22:48 +0000
Message-ID: <187507.rc950635883@nixpkgs.nixlore.dev>
In-Reply-To: <187507.rc950562551@nixpkgs.nixlore.dev>
References: <187507@nixpkgs.nixlore.dev> <187507.rc950562551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187507#discussion_r950635883
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -4,13 +4,31 @@ with lib;
> [...]
> +  gamescopeSessionFile = (pkgs.writeTextDir "share/wayland-sessions/steam.desktop" ''
> +    [Desktop Entry]
> +    Name=Steam
> +    Comment=A digital distribution platform
> +    Exec=${pkgs.writeShellScript "steam-gamescope" ''
> +      gamescope -- steam -tenfoot -pipewire-dmabuf
> +    ''}
> +    Type=Application

I'm not sure if that's correct in this case, since the desktop file must live at "share/wayland-sessions/steam.desktop", and `makeDesktopItem` hardcodes ["share/applications"](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/make-desktopitem/default.nix#L115) which is useless for `services.xserver.displayManager.sessionPackages`.

Although, perhaps it would be useful to modify `makeDesktopItem` to allow for overriding the destination?
