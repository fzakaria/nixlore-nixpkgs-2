From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: non-invasive fix for permanent disconnects on unstable network (e.g. laptops) from dyndns endpoints
Date: Tue, 27 Sep 2022 13:27:13 +0000
Message-ID: <140890.rc981244693@nixpkgs.nixlore.dev>
In-Reply-To: <140890.rc981214787@nixpkgs.nixlore.dev>
References: <140890@nixpkgs.nixlore.dev> <140890.rc981214787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140890#discussion_r981244693
X-GitHub-Login: zarelit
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

@jian-lin I think toString is required, the options' values are integers and if you don't cast explicitly you get `error: cannot coerce an integer to a string`
