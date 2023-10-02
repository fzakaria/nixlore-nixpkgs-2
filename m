From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: fix wait-online on networking.useDHCP default configuration
Date: Mon, 02 Oct 2023 00:06:32 +0000
Message-ID: <258345.rc1342206812@nixpkgs.nixlore.dev>
In-Reply-To: <258345.rc1342199624@nixpkgs.nixlore.dev>
References: <258345@nixpkgs.nixlore.dev> <258345.rc1342199624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258345#discussion_r1342206812
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-systemd.nix b/nixos/modules/tasks/network-interfaces-systemd.nix
> @@ -59,8 +59,12 @@ let
> [...]
> 
> -      # When wait-online.anyInterface is enabled, RequiredForOnline really
> -      # means "sufficient for online", so we can enable it.
> +      # When wait-online.anyInterface is enabled (which it is by default due to
> +      # systemd no longer considering "all interfaces not required for online"
> +      # to be sufficient for being online
> +      # <https://github.com/systemd/systemd/issues/29388>), RequiredForOnline
> +      # really means "sufficient for online", so we can enable it.

Leaving it as unconfigured is equivalent to setting it to true with the exception of if it is set to down by default. https://github.com/systemd/systemd/blob/117843fe95f091df1ddc87aaa60f1a2a8698d120/src/network/networkd-network.c#L282-L292

My thought process with leaving this code here is that if you *are* manually setting up networks *and* deliberately unset --any, you definitely don't want the default networks to be required to be considered online (e.g. in the case of a laptop with an Ethernet card that is not plugged in). But then again in that case I feel like you just want to turn off the default networks.

Feels like the global setting of --any is a clumsy tool from upstream, and I don't really know how to effectively use it.

On further thought I agree we should probably just delete this stuff though. Since it's an edge case of an edge case and if you really really care, you would override it.
