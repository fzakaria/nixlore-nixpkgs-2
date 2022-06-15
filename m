From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/networkd: reimplement useDHCP in a sensible way
Date: Wed, 15 Jun 2022 15:35:39 +0000
Message-ID: <167327.rc898135214@nixpkgs.nixlore.dev>
In-Reply-To: <167327.patch.aa849e147859@nixpkgs.nixlore.dev>
References: <167327@nixpkgs.nixlore.dev> <167327.patch.aa849e147859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167327#discussion_r898135214
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-systemd.nix b/nixos/modules/tasks/network-interfaces-systemd.nix
> @@ -80,6 +74,42 @@ in
> [...]
> +          # more likely to result in interfaces being configured to
> +          # use DHCP when they shouldn't.
> +
> +          # We set RequiredForOnline to false, because it's fairly
> +          # common for such devices to have multiple interfaces and
> +          # only one of them to be connected (e.g. a laptop with
> +          # ethernet and WiFi interfaces). Maybe one day networkd will
> +          # support "any"-style RequiredForOnline...

It does now! `systemd.network.wait-online.anyInterface = true;`

https://github.com/NixOS/nixpkgs/pull/178046
