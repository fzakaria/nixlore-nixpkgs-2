From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: add missing options for DHCPServer and IPV6SendRA
Date: Fri, 26 Aug 2022 06:20:04 +0000
Message-ID: <188309.rc955695207@nixpkgs.nixlore.dev>
In-Reply-To: <188309.patch.8b74b21d237e@nixpkgs.nixlore.dev>
References: <188309@nixpkgs.nixlore.dev> <188309.patch.8b74b21d237e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188309#discussion_r955695207
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -817,10 +819,15 @@ let
> [...]
>            "LPR"
>            "EmitRouter"
> +          "Router"
>            "EmitTimezone"
>            "Timezone"
>            "SendOption"
>            "SendVendorOption"
> +          "BindToInterface"

Add an assertion for `BindToInterface`

> Takes a boolean value. When "yes", DHCP server socket will be bound to its network interface and all socket communication will be restricted to this interface. Defaults to "yes", except if RelayTarget= is used (see below), in which case it defaults to "no".
