From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: non-invasive fix for permanent disconnects on unstable network (e.g. laptops) from dyndns endpoints
Date: Thu, 11 Aug 2022 01:48:51 +0000
Message-ID: <140890.rc943041309@nixpkgs.nixlore.dev>
In-Reply-To: <140890.rc739112240@nixpkgs.nixlore.dev>
References: <140890@nixpkgs.nixlore.dev> <140890.rc739112240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140890#discussion_r943041309
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -320,7 +320,18 @@ let
>                  # cannot be used with systemd timers (see `man systemd.timer`),
>                  # which is why `simple` with a loop is the best choice here.
>                  # It also makes starting and stopping easiest.
> +                #
> +                # Retry even after "Name or service not known" dns failures:
> +                Restart = "on-failure";
> +                RestartSec = "${toString peer.dynamicEndpointRefreshSeconds}";

What is the rationale for tying `RestartSec` to `dynamicEndpointRefreshSeconds`? The default value is `0`, which probably isn't useful here. (And it should be possible to handle start failures without enabling dynamicEndpointRefresh.)

Is the systemd default of 100ms too fast? A new option with a default of something like 5 seconds seems warranted.
