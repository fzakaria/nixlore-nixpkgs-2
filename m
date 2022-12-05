From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nimbus: init at 23.2.0
Date: Mon, 05 Dec 2022 20:57:22 +0000
Message-ID: <193216.rc1040087598@nixpkgs.nixlore.dev>
In-Reply-To: <193216.r1205258323@nixpkgs.nixlore.dev>
References: <193216@nixpkgs.nixlore.dev> <193216.r1205258323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193216#discussion_r1040087598
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/blockchain/nimbus/beacon-node.nix b/nixos/modules/services/blockchain/nimbus/beacon-node.nix
> @@ -0,0 +1,236 @@
> [...]
> +          "--subscribe-all-subnets=${boolToString cfg.subAllSubnets}"
> +          "--doppelganger-detection=${boolToString cfg.doppelganger}"
> +          "--rest=${boolToString cfg.rest.enable}"
> +        ] ++ optionals cfg.rest.enable [
> +          "--rest-address=${cfg.rest.address}"
> +          "--rest-port=${toString cfg.rest.port}"
> +        ] ++ [
> +          "--metrics=${boolToString cfg.metrics.enable}"

```suggestion
          "--rest=${boolToString cfg.rest.enable}"
          "--metrics=${boolToString cfg.metrics.enable}"
        ] ++ optionals cfg.rest.enable [
          "--rest-address=${cfg.rest.address}"
          "--rest-port=${toString cfg.rest.port}"
```
