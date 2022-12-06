From: "arnetheduck" <arnetheduck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nimbus: init at 23.2.0
Date: Tue, 06 Dec 2022 09:18:58 +0000
Message-ID: <193216.rc1040697085@nixpkgs.nixlore.dev>
In-Reply-To: <193216.rc1040087230@nixpkgs.nixlore.dev>
References: <193216@nixpkgs.nixlore.dev> <193216.rc1040087230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193216#discussion_r1040697085
X-GitHub-Login: arnetheduck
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

It may take some time to commit the database journal at shutdown, depending on drive speed - typically it's (a lot) faster, this guards against edge cases which would cause unnecessary corruption.
