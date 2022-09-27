From: "seb314" <seb314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: non-invasive fix for permanent disconnects on unstable network (e.g. laptops) from dyndns endpoints
Date: Tue, 27 Sep 2022 21:09:53 +0000
Message-ID: <140890.rc981717661@nixpkgs.nixlore.dev>
In-Reply-To: <140890.rc981214787@nixpkgs.nixlore.dev>
References: <140890@nixpkgs.nixlore.dev> <140890.rc981214787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140890#discussion_r981717661
X-GitHub-Login: seb314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -320,7 +335,16 @@ let
>                  # cannot be used with systemd timers (see `man systemd.timer`),
>                  # which is why `simple` with a loop is the best choice here.
>                  # It also makes starting and stopping easiest.
> +                #
> +                # Retry even after "Name or service not known" dns failures:
> +                Restart = "always";
> +                RestartSec = "${toString (if null != peer.dynamicEndpointRefreshRestartSeconds

I got the same coercion error initially, but assigning the integer directly worked :-)
