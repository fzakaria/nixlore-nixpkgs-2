From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Launch GameScope/Steam session from Display Manager
Date: Thu, 27 Apr 2023 01:02:59 +0000
Message-ID: <187507.rc1178526893@nixpkgs.nixlore.dev>
In-Reply-To: <187507.rc1100131776@nixpkgs.nixlore.dev>
References: <187507@nixpkgs.nixlore.dev> <187507.rc1100131776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187507#discussion_r1178526893
X-GitHub-Login: nrdxp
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

I added this in the latest rebase.
