From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/networkd: add/update Link/Netdev Options
Date: Sat, 15 Jan 2022 21:14:23 +0000
Message-ID: <154207.rc785352671@nixpkgs.nixlore.dev>
In-Reply-To: <154207.rc780910837@nixpkgs.nixlore.dev>
References: <154207@nixpkgs.nixlore.dev> <154207.rc780910837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154207#discussion_r785352671
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -67,12 +83,37 @@ let
> [...]
>  
>      netdev = let
>  
> +      macvlanChecks = [
> +        (assertOnlyFields [
> +          "Mode"
> +          "SourceMACAddress"
> +          "BroadcastMulticastQueueLength"

The Problem with a check for `SourceMACAddress` is that it can contain multiple MACAddresses:

> A whitespace-separated list of remote hardware addresses allowed on the MACVLAN. This option only has an effect in source mode. Use full colon-, hyphen- or dot-delimited hexadecimal. This option may appear more than once, in which case the lists are merged. If the empty string is assigned to this option, the list of hardware addresses defined prior to this is reset. Defaults to unset.

I don't think there's a check for that scenarioa and i kinda don't feel like writing one :sweat_smile:

As for `BroadcastMulticastQueueLength` i'm going to add a check :+1:
