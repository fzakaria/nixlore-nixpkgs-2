From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: non-invasive fix for permanent disconnects on unstable network (e.g. laptops) from dyndns endpoints
Date: Mon, 08 Aug 2022 16:29:45 +0000
Message-ID: <140890.rc940438449@nixpkgs.nixlore.dev>
In-Reply-To: <140890.rc739112240@nixpkgs.nixlore.dev>
References: <140890@nixpkgs.nixlore.dev> <140890.rc739112240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140890#discussion_r940438449
X-GitHub-Login: SuperSandro2000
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

I don't think we need an extra option for that. system will only restart it 5 times in a row anyway and if someone really wants to change this they can always set systemdServices.
