From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Launch GameScope/Steam session from Display Manager
Date: Tue, 30 Aug 2022 23:27:56 +0000
Message-ID: <187507.rc959013433@nixpkgs.nixlore.dev>
In-Reply-To: <187507.rc950562551@nixpkgs.nixlore.dev>
References: <187507@nixpkgs.nixlore.dev> <187507.rc950562551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187507#discussion_r959013433
X-GitHub-Login: IvarWithoutBones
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

Having the option to override the location of the produced desktop file definitely seems useful to me, even if nothing else in nixpkgs uses it now.
