From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/minecraft-server: let server shutdown cleanly
Date: Thu, 21 Jul 2022 01:28:16 +0000
Message-ID: <182149.rc926174322@nixpkgs.nixlore.dev>
In-Reply-To: <182149.rc925950339@nixpkgs.nixlore.dev>
References: <182149@nixpkgs.nixlore.dev> <182149.rc925950339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182149#discussion_r926174322
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/minecraft-server.nix b/nixos/modules/services/games/minecraft-server.nix
> @@ -172,16 +181,39 @@ in {
> [...]
> +        ExecStop = "${stopScript} $MAINPID";
>          Restart = "always";
>          User = "minecraft";
>          WorkingDirectory = cfg.dataDir;
> +
> +        KillSignal = "SIGCONT";
> +        TimeoutStopSec = "120s";
> +        RestartSec = "15s";

> Modpacks. certain modpacks may take forever to start and shut down, this value was heightened to help with this.

Is this because of the server's improper shutdown behavior, so systemd would see the server as shut down when it actually isn't, and try to restart it (so adding the delay helps this)?

(I'm just asking as a hypothetical, since the new stop script fixes this by waiting for the actual shutdown(?))
