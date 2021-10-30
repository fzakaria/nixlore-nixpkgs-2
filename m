From: "seb314" <seb314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: non-invasive fix for permanent disconnects on unstable network (e.g. laptops) from dyndns endpoints
Date: Sat, 30 Oct 2021 18:56:55 +0000
Message-ID: <140890.rc739686967@nixpkgs.nixlore.dev>
In-Reply-To: <140890.rc739112240@nixpkgs.nixlore.dev>
References: <140890@nixpkgs.nixlore.dev> <140890.rc739112240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140890#discussion_r739686967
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

I'm somewhat hesitant to introduce a whole new option for this case (partly because I don't have a straightforward way to trigger the dns failure and test the change right now). 
Why is it that your use case would benefit from such a short retry interval for dns refresh? Does the unstable network crash wireguard entirely and not "only" stop the dns refresh service?
