From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/minecraft-server: let server shutdown cleanly
Date: Wed, 20 Jul 2022 18:46:54 +0000
Message-ID: <182149.rc925950339@nixpkgs.nixlore.dev>
In-Reply-To: <182149.patch.63cdae620be2@nixpkgs.nixlore.dev>
References: <182149@nixpkgs.nixlore.dev> <182149.patch.63cdae620be2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182149#discussion_r925950339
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

Can you please explain why these values were added? My understanding is that:

1. Telling systemd to send `SIGCONT` is basically making sure it never kills the process on its own (since, if my understanding of this is correct, `SIGCONT` is a noop if the process is running), and waits for the stop script to complete
2. This makes sure that `SIGCONT` isn't sent too early(?)
3. Why add a higher wait in between (automatic) restarts?

Thanks!
