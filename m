From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/minecraft-server: let server shutdown cleanly
Date: Thu, 21 Jul 2022 18:51:39 +0000
Message-ID: <182149.rc927006496@nixpkgs.nixlore.dev>
In-Reply-To: <182149.patch.63cdae620be2@nixpkgs.nixlore.dev>
References: <182149@nixpkgs.nixlore.dev> <182149.patch.63cdae620be2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182149#discussion_r927006496
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/minecraft-server.nix b/nixos/modules/services/games/minecraft-server.nix
> @@ -22,6 +22,15 @@ let
> [...]
> +    echo stop > ${config.systemd.sockets.minecraft-server.socketConfig.ListenFIFO}
> +
> +    # Wait for the PID of the minecraft server to dissapear before
> +    # returning, so systemd doesnt attempt to SIGKILL it.
> +    while kill -0 "$1" 2> /dev/null; do
> +      sleep 1s
> +    done
> +  '';

```suggestion
  stopScript = pkgs.writeShellScript "minecraft-server-stop" ''
    echo stop > ${config.systemd.sockets.minecraft-server.socketConfig.ListenFIFO}

    # Wait for the PID of the minecraft server to disappear before
    # returning, so systemd doesn't attempt to SIGKILL it.
    while kill -0 "$1" 2> /dev/null; do
      sleep 1s
    done
  '';
```
