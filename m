From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Launch GameScope/Steam session from Display Manager
Date: Wed, 08 Feb 2023 13:48:16 +0000
Message-ID: <187507.rc1100165233@nixpkgs.nixlore.dev>
In-Reply-To: <187507.rc1100131776@nixpkgs.nixlore.dev>
References: <187507@nixpkgs.nixlore.dev> <187507.rc1100131776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187507#discussion_r1100165233
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -4,18 +4,44 @@ with lib;
> [...]
> +    }
> +  );
> +
> +  gamescopeSessionFile = (pkgs.writeTextDir "share/wayland-sessions/steam.desktop" ''
> +    [Desktop Entry]
> +    Name=Steam
> +    Comment=A digital distribution platform
> +    Exec=${pkgs.writeShellScript "steam-gamescope" ''

Ok, I did it here: https://github.com/PedroHLC/nixpkgs/commit/4e4c9644270ef21770c8d835a36da1c81b1c7bb1.

Opened TTY3, logged in, typed `steam-gamescope`, and this thing is working amazingly.
