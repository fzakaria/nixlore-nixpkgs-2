From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/networkd: add/update Link/Netdev Options
Date: Mon, 10 Jan 2022 06:08:51 +0000
Message-ID: <154207.rc780910044@nixpkgs.nixlore.dev>
In-Reply-To: <154207.patch.94bae00848d9@nixpkgs.nixlore.dev>
References: <154207@nixpkgs.nixlore.dev> <154207.patch.94bae00848d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154207#discussion_r780910044
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -67,12 +83,37 @@ let
> [...]
>          (assertRange "CombinedChannels" 1 4294967295)
>          (assertInt "RxBufferSize")
> +        (assertInt "RxMiniBufferSize")
> +        (assertInt "RxJumboBufferSize")
>          (assertInt "TxBufferSize")
> +        (assertValueOneOf "RxFlowControl" boolValues)
> +        (assertValueOneOf "AutoNegotiationFlowControl" boolValues)
> +        (assertByteFormat "GenericSegmentOffloadMaxBytes")

can this one have a range check too? if not it's probably fine to make it a plain int.
