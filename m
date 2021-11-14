From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: add BatmanAdvanced options
Date: Sun, 14 Nov 2021 18:45:15 +0000
Message-ID: <145963.rc748892936@nixpkgs.nixlore.dev>
In-Reply-To: <145963.patch.6acddf38a252@nixpkgs.nixlore.dev>
References: <145963@nixpkgs.nixlore.dev> <145963.patch.6acddf38a252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145963#discussion_r748892936
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -381,6 +382,29 @@ let
> [...]
> +          "RoutingAlgorithm"
> +        ])
> +        (assertValueOneOf "GatewayMode" ["off" "client" "server"])
> +        (assertValueOneOf "Aggregation" boolValues)
> +        (assertValueOneOf "BridgeLoopAvoidance" boolValues)
> +        (assertValueOneOf "DistributedArpTable" boolValues)
> +        (assertValueOneOf "Fragmentation" boolValues)
> +        (assertInt "HopPenalty")

This could be `assertRange "HopPanelty 0 255`
