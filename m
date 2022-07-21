From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/minecraft-server: let server shutdown cleanly
Date: Thu, 21 Jul 2022 17:51:40 +0000
Message-ID: <182149.rc926956083@nixpkgs.nixlore.dev>
In-Reply-To: <182149.rc926176958@nixpkgs.nixlore.dev>
References: <182149@nixpkgs.nixlore.dev> <182149.rc926176958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182149#discussion_r926956083
X-GitHub-Login: winterqt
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

You're right, not sure why I thought `writeShellScriptBin` was the right one, as opposed to `writeShellScript`. (I was thinking of the behavior of `writeShellScript`, so no clue what happened there.)
