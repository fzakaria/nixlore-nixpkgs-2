From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/networkd: add/update Link/Netdev Options
Date: Sat, 15 Jan 2022 20:31:04 +0000
Message-ID: <154207.rc785349281@nixpkgs.nixlore.dev>
In-Reply-To: <154207.rc780910044@nixpkgs.nixlore.dev>
References: <154207@nixpkgs.nixlore.dev> <154207.rc780910044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154207#discussion_r785349281
X-GitHub-Login: herbetom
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

The docy say the following for `GenericSegmentOffloadMaxBytes`:
> Specifies the maximum size of a Generic Segment Offload (GSO) packet the device should accept. 
> The usual suffixes K, M, G are supported and are understood to the base of 1024. An unsigned integer in the range 1...65536. Defaults to unset.

`assertByteFormat` is the following check:

https://github.com/NixOS/nixpkgs/blob/5758299f95a26f6c28d7fef36de81ba70716ddb1/nixos/lib/systemd-lib.nix#L39-L49

I mainly used this check because it's also what was used for the other `Bytes` parameters like `MTUBytes`.
