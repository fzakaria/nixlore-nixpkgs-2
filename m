From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/networkd: add/update Link/Netdev Options
Date: Sat, 15 Jan 2022 21:19:40 +0000
Message-ID: <154207.rc785353073@nixpkgs.nixlore.dev>
In-Reply-To: <154207.rc780912134@nixpkgs.nixlore.dev>
References: <154207@nixpkgs.nixlore.dev> <154207.rc780912134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154207#discussion_r785353073
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -131,34 +173,67 @@ let
> [...]
>        ];
>  
> +      sectionBridge = checkUnitConfig "Bridge" [
> +        (assertOnlyFields [
> +          "HelloTimeSec"
> +          "MaxAgeSec"
> +          "ForwardDelaySec"
> +          "AgeingTimeSec"

none of the other `*Sec` Options are checked. I would kinda could imagine that systemd offers support for other time units. As far as i remember they usually only mention the base unit and offer support for others ...

But i haven't checked either.
