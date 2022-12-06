From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nimbus: init at 23.2.0
Date: Tue, 06 Dec 2022 08:57:43 +0000
Message-ID: <193216.rc1040674712@nixpkgs.nixlore.dev>
In-Reply-To: <193216.rc1040087230@nixpkgs.nixlore.dev>
References: <193216@nixpkgs.nixlore.dev> <193216.rc1040087230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193216#discussion_r1040674712
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/blockchain/nimbus/beacon-node.nix b/nixos/modules/services/blockchain/nimbus/beacon-node.nix
> @@ -0,0 +1,236 @@
> [...]
> +          "--metrics-port=${toString cfg.metrics.port}"
> +        ] ++ (forEach cfg.web3Urls (u: "--web3-url=${u}"))
> +          ++ optionals (cfg.jwtSecret != null) ["--jwt-secret=${cfg.jwtSecret}"]
> +          ++ optionals (cfg.suggestedFeeRecipient != null) ["--suggested-fee-recipient=${cfg.suggestedFeeRecipient}"]
> +          ++ (forEach cfg.extraArgs escapeShellArg));
> +
> +        WorkingDirectory = cfg.dataDir;
> +        TimeoutSec = 1200;

This is simply the timeout I coped from the official service config:
https://github.com/status-im/nimbus-eth2/blob/7dd4718735749362c50ad9d3d61a4b75e474d82c/scripts/package_src/nimbus_beacon_node/image/lib/systemd/system/nimbus_beacon_node.service#L54

@arnetheduck any idea why it's set so high? I see you committed that.
