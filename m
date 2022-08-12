From: "seb314" <seb314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: non-invasive fix for permanent disconnects on unstable network (e.g. laptops) from dyndns endpoints
Date: Fri, 12 Aug 2022 18:40:13 +0000
Message-ID: <140890.rc944737511@nixpkgs.nixlore.dev>
In-Reply-To: <140890.rc739112240@nixpkgs.nixlore.dev>
References: <140890@nixpkgs.nixlore.dev> <140890.rc739112240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140890#discussion_r944737511
X-GitHub-Login: seb314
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

@Majiir the rationale was that I wanted to avoid the need for an additional option, but did not want to pick an arbitrary default that might be way off for some users. dynamicEndpointRefreshSeconds should approximately indicate the user's tolerance for wireguard downtime, after all. (although in the case of dns changes, not of network interruptions).

The default case of dynamicEndpointRefreshSeconds = 0 should not be a problem, because in that case the restart logic is not created.

I'd be happy with an optional dedicated option, with dynamicEndpointRefreshSeconds as the default value. Would that work for you @Majiir?

@SuperSandro2000 would such an option be acceptable?
