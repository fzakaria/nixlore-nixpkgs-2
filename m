From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: non-invasive fix for permanent disconnects on unstable network (e.g. laptops) from dyndns endpoints
Date: Fri, 29 Oct 2021 10:16:33 +0000
Message-ID: <140890.rc739112240@nixpkgs.nixlore.dev>
In-Reply-To: <140890.patch.82c5c3c9a9b5@nixpkgs.nixlore.dev>
References: <140890@nixpkgs.nixlore.dev> <140890.patch.82c5c3c9a9b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140890#discussion_r739112240
X-GitHub-Login: jian-lin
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

Maybe we can add a new option for `RestartSec`. For my use case, I prefer a small value like 1s, which is much smaller than my `dynamicEndpointRefreshSeconds`.
