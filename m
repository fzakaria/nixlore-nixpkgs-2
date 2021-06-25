From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireguard: add options to punch-through non-symmetric NATs
Date: Fri, 25 Jun 2021 00:45:35 +0000
Message-ID: <128014.rc658376363@nixpkgs.nixlore.dev>
In-Reply-To: <128014.patch.f98486028202@nixpkgs.nixlore.dev>
References: <128014@nixpkgs.nixlore.dev> <128014.patch.f98486028202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128014#discussion_r658376363
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -309,6 +366,11 @@ let
>          path = with pkgs; [ iproute2 wireguard-tools ];
>  
>          serviceConfig =
> +          {
> +            # Overcomes failure to resolve the endpoint's host
> +            # (eg, when the resolver is not yet reachable).
> +            Restart = "on-failure";

Since the network can be down arbitrarily long, we should probably set

```
unitConfig.StartLimitIntervalSec = 0;
```

otherwise systemd will restart the service only a few times until the resetart limit is reached (see #53852, https://unix.stackexchange.com/questions/289629/systemd-restart-always-is-not-honored#comment691882_324297).
