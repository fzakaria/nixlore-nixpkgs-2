From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: update netdev options
Date: Sun, 08 May 2022 11:45:19 +0000
Message-ID: <170632.rc867478560@nixpkgs.nixlore.dev>
In-Reply-To: <170632.patch.7120c30d2856@nixpkgs.nixlore.dev>
References: <170632@nixpkgs.nixlore.dev> <170632.patch.7120c30d2856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170632#discussion_r867478560
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -1650,10 +1997,54 @@ let
> [...]
> +          [BareUDP]
> +          ${attrsToSection def.bareUDPConfig}
> +        ''
> +        + optionalString (def.l2tpConfig != { }) ''
> +          [L2TP]
> +          ${attrsToSection def.l2tpConfig}
> +        ''
> +        + optionalString (def.l2tpConfig != { }) ''

Duplicate?
