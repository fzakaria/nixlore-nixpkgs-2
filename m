From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/networkd: add/update Link/Netdev Options
Date: Mon, 10 Jan 2022 06:13:34 +0000
Message-ID: <154207.rc780911754@nixpkgs.nixlore.dev>
In-Reply-To: <154207.patch.94bae00848d9@nixpkgs.nixlore.dev>
References: <154207@nixpkgs.nixlore.dev> <154207.patch.94bae00848d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154207#discussion_r780911754
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -131,34 +173,67 @@ let
> [...]
> +        (assertRange "Priority" 0 65535)
> +        (assertValueOneOf "MulticastQuerier" boolValues)
> +        (assertValueOneOf "MulticastSnooping" boolValues)
> +        (assertValueOneOf "VLANFiltering" boolValues)
> +        (assertValueOneOf "VLANProtocol" ["802.1q" "802.1ad"])
> +        (assertValueOneOf "STP" boolValues)
> +        (assertInt "MulticastIGMPVersion")
> +        (assertValueOneOf "MulticastIGMPVersion" [2 3])

the `assertInt` is redundant here
