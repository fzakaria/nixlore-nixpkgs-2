From: "Anillc" <Anillc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: update netdev options
Date: Sun, 08 May 2022 15:36:13 +0000
Message-ID: <170632.rc867508208@nixpkgs.nixlore.dev>
In-Reply-To: <170632.rc867478560@nixpkgs.nixlore.dev>
References: <170632@nixpkgs.nixlore.dev> <170632.rc867478560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170632#discussion_r867508208
X-GitHub-Login: Anillc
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

edited
