From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/minecraft-server: let server shutdown cleanly
Date: Thu, 21 Jul 2022 14:08:35 +0000
Message-ID: <182149.rc926722442@nixpkgs.nixlore.dev>
In-Reply-To: <182149.rc926176958@nixpkgs.nixlore.dev>
References: <182149@nixpkgs.nixlore.dev> <182149.rc926176958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182149#discussion_r926722442
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/minecraft-server.nix b/nixos/modules/services/games/minecraft-server.nix
> @@ -22,6 +22,15 @@ let
> [...]
> +    #!${pkgs.runtimeShell}
> +
> +    echo stop > ${config.systemd.sockets.minecraft-server.socketConfig.ListenFIFO}
> +
> +    while kill -0 "$1" 2> /dev/null; do
> +      sleep 1s
> +    done
> +  '';

I swapped it to `writeShellScript`, but i did not use the `Bin` version as this is not a binary meant to be run by a user, only to be called directly by systemd inside the `ExecStop` part of the minecraft-server.service file. This use should make it clear that it is not a binary you should ever add to your PATH.
