From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nimbus: init at 23.2.0
Date: Tue, 06 Dec 2022 23:06:27 +0000
Message-ID: <193216.rc1041560994@nixpkgs.nixlore.dev>
In-Reply-To: <193216.rc1040087598@nixpkgs.nixlore.dev>
References: <193216@nixpkgs.nixlore.dev> <193216.rc1040087598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193216#discussion_r1041560994
X-GitHub-Login: jakubgs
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

I disagree. I'd say mixing different prefixes is what's confusing. All `--rest*` flags and all `--metrics*` flags should be grouped in their respective blocks.
