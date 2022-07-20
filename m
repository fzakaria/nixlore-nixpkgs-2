From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/minecraft-server: let server shutdown cleanly
Date: Wed, 20 Jul 2022 20:01:27 +0000
Message-ID: <182149.rc926006257@nixpkgs.nixlore.dev>
In-Reply-To: <182149.rc925950339@nixpkgs.nixlore.dev>
References: <182149@nixpkgs.nixlore.dev> <182149.rc925950339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182149#discussion_r926006257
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

1 and 2. `SIGCONT` was taken from a previous version of the systemd file where the script did not wait to exit, causing systemd to send a `SIGTERM/SIGKILL` early causing issues. This has now been removed due to the newer shutdown script not needing the initial kill signal to be a `SIGCONT`.

3. Modpacks. certain modpacks may take forever to start and shut down, this value was heightened to help with this. But i realize it may be better to leave it at its default setting, and let people who run heavily modified modpacks to add in a higher restart time and wait time. Vanilla, Fabric, and Quilt all work great with the defaults of `90s` timeout and `100ms` wait, its only Forge that i know of who has issues with too quick restart times or too low wait times.
