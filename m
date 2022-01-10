From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/networkd: add/update Link/Netdev Options
Date: Mon, 10 Jan 2022 06:43:08 +0000
Message-ID: <154207.rc780921419@nixpkgs.nixlore.dev>
In-Reply-To: <154207.patch.94bae00848d9@nixpkgs.nixlore.dev>
References: <154207@nixpkgs.nixlore.dev> <154207.patch.94bae00848d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154207#discussion_r780921419
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -1545,10 +1956,54 @@ let
> [...]
> +          [BareUDP]
> +          ${attrsToSection def.bareudpConfig}
> +        ''
> +        + optionalString (def.l2tpConfig != { }) ''
> +          [L2TP]
> +          ${attrsToSection def.l2tpConfig}
> +        ''
> +        + flip concatMapStrings def.addresses (x: ''

```suggestion
        + flip concatMapStrings def.l2tpSessions (x: ''
```
