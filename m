From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/minecraft-server: let server shutdown cleanly
Date: Thu, 21 Jul 2022 14:12:17 +0000
Message-ID: <182149.rc926728284@nixpkgs.nixlore.dev>
In-Reply-To: <182149.rc925950339@nixpkgs.nixlore.dev>
References: <182149@nixpkgs.nixlore.dev> <182149.rc925950339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182149#discussion_r926728284
X-GitHub-Login: soupglasses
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

I dont fully know what forge mods do exactly, but some get really really mad if you start them up inside the same second that it just shut down on. So a `RestartSec = "2s"` may have worked just as well, but i have just pushed it up in `5s` increments each time i had issues with a Forge modpack complaining about starting up too soon from its last shutdown.

For the exacts, i sadly cant say, it was 2 years ago i put these defaults into my systemd service file. But they are not needed, so thanks for spotting that.
