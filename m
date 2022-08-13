From: "seb314" <seb314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: non-invasive fix for permanent disconnects on unstable network (e.g. laptops) from dyndns endpoints
Date: Sat, 13 Aug 2022 08:18:48 +0000
Message-ID: <140890.rc945112025@nixpkgs.nixlore.dev>
In-Reply-To: <140890.rc945032031@nixpkgs.nixlore.dev>
References: <140890@nixpkgs.nixlore.dev> <140890.rc945032031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140890#discussion_r945112025
X-GitHub-Login: seb314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -320,7 +320,14 @@ let
>                  # cannot be used with systemd timers (see `man systemd.timer`),
>                  # which is why `simple` with a loop is the best choice here.
>                  # It also makes starting and stopping easiest.
> +                #
> +                # Retry even after "Name or service not known" dns failures:
> +                Restart = "always";

Would we actually want that, though?
From my point of view, the primary intention of this PR is that wireguard should reconnect after it fails, pretty much no matter what.
If there are other failure cases than the dns failure that we are aware of here, we'd still want it to retry, right? (an unnesessary retry seems harmless, an avoidable permanent disconnect can be bad and require manual intervention)
