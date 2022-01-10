From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/networkd: add/update Link/Netdev Options
Date: Mon, 10 Jan 2022 06:04:53 +0000
Message-ID: <154207.rc780908438@nixpkgs.nixlore.dev>
In-Reply-To: <154207.patch.94bae00848d9@nixpkgs.nixlore.dev>
References: <154207@nixpkgs.nixlore.dev> <154207.patch.94bae00848d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154207#discussion_r780908438
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -41,10 +44,23 @@ let
> [...]
> +          "AutoNegotiationFlowControl"
> +          "GenericSegmentOffloadMaxBytes"
> +          "GenericSegmentOffloadMaxSegments"
>          ])
>          (assertValueOneOf "MACAddressPolicy" ["persistent" "random" "none"])
>          (assertMacAddress "MACAddress")
> +        (assertInt "TransmitQueues")
> +        (assertRange "TransmitQueues" 0 4096)

systemd states that this (and `ReceiveQueues`) take have a lower bound of `1`, not `0`. why the difference?
