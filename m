From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/networkd: add/update Link/Netdev Options
Date: Sat, 15 Jan 2022 21:28:43 +0000
Message-ID: <154207.rc785353757@nixpkgs.nixlore.dev>
In-Reply-To: <154207.rc780913940@nixpkgs.nixlore.dev>
References: <154207@nixpkgs.nixlore.dev> <154207.rc780913940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154207#discussion_r785353757
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -207,6 +282,142 @@ let
> [...]
> +      ];
> +
> +      # NOTE The Key directive is missing on purpose here, please
> +      # do not add it to this list. The nix store is world-readable let's
> +      # refrain ourselves from providing a footgun.
> +      sectionMACsecTransmitAssociation = checkUnitConfig "MACsecTransmitAssociation" [
> +        (assertOnlyFields [
> +          "PacketNumber"

`(assertRange "PacketNumber" 1 4294967295)` should work. nix ints are 64 bit, so there's no wrapping from signed/unsignedness here.
