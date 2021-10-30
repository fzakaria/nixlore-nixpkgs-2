From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: non-invasive fix for permanent disconnects on unstable network (e.g. laptops) from dyndns endpoints
Date: Sat, 30 Oct 2021 19:36:21 +0000
Message-ID: <140890.rc739690251@nixpkgs.nixlore.dev>
In-Reply-To: <140890.rc739112240@nixpkgs.nixlore.dev>
References: <140890@nixpkgs.nixlore.dev> <140890.rc739112240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140890#discussion_r739690251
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

>  don't have a straightforward way to trigger the dns failure

I think disconnect your computer from the Internet will cause the dns failure.

> Why is it that your use case would benefit from such a short retry interval for dns refresh?

For example, if my laptop switches the wifi and `wireguard-{interface}-peer-{publickey}-refresh.service` queries dns and fails during the time when there is no network connection, I have to wait for it to rerun to re-establish a wireguard tunnel. To re-establish the wireguard tunnel as soon as possible, I want to set `RestartSec` to a small value.
