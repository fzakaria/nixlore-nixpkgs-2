From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Launch GameScope/Steam session from Display Manager
Date: Sun, 21 Aug 2022 00:28:42 +0000
Message-ID: <187507.rc950764813@nixpkgs.nixlore.dev>
In-Reply-To: <187507.rc950562551@nixpkgs.nixlore.dev>
References: <187507@nixpkgs.nixlore.dev> <187507.rc950562551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187507#discussion_r950764813
X-GitHub-Login: SuperSandro2000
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

> services.xserver.displayManager.sessionPackages

Do you know of any other usecases that need a different place for the desktop file? If there are multiple we should definitely add an option to change the directory otherwise I am a bit undecided.
