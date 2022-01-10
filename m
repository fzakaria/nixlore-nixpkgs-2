From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/networkd: add/update Link/Netdev Options
Date: Mon, 10 Jan 2022 06:24:31 +0000
Message-ID: <154207.rc780914840@nixpkgs.nixlore.dev>
In-Reply-To: <154207.patch.94bae00848d9@nixpkgs.nixlore.dev>
References: <154207@nixpkgs.nixlore.dev> <154207.patch.94bae00848d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154207#discussion_r780914840
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -253,22 +464,35 @@ let
> [...]
>          (assertOnlyFields [
> -          "Port"
>            "Encapsulation"
> +          "Port"
> +          "PeerPort"
>            "Protocol"
> +          "Peer"
> +          "Local"

just fyi: these are missing because there's no way (that we've found) to make them work properly in the nixos framework. they only work if the addresses are available when the fou netdev is created, which never happens with dhcp and is really hard with static addressing due to how nixos orders its units.
