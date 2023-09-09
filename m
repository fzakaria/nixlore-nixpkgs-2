From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] programs.steam: add localNetworkGameTransfers.openFirewall option
Date: Sat, 09 Sep 2023 23:57:55 +0000
Message-ID: <235274.rc1320667484@nixpkgs.nixlore.dev>
In-Reply-To: <235274.patch.d1452b4c1dc5@nixpkgs.nixlore.dev>
References: <235274@nixpkgs.nixlore.dev> <235274.patch.d1452b4c1dc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235274#discussion_r1320667484
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -148,6 +156,10 @@ in {
>          allowedTCPPorts = [ 27015 ]; # SRCDS Rcon port
>          allowedUDPPorts = [ 27015 ]; # Gameplay traffic
>        })
> +
> +      (mkIf cfg.localNetworkGameTransfers.openFirewall {
> +        allowedTCPPorts = [ 24070 ];
> +      })

It matches the current pattern for the firewall settings, but IMO it would be prettier if we reformat the whole `networking.firewall` section like this:
```nix
networking.firewall = {
  allowedTCPPorts =
    optional cfg.remotePlay.openFirewall 27036 ++
    optional cfg.dedicatedServer.openFirewall 27015 ++
    optional cfg.localNetworkGameTransfers.openFirewall 24070;
  allowedUDPPorts =
    optional cfg.dedicatedServer.openFirewall 27015;
  allowedUDPPortRanges =
    optional cfg.remotePlay.openFirewall { from = 27031; to = 27036; };
};
```

CC @mkg20001 as module maintainer
