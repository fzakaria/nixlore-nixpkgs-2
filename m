From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/wg-quick: add autostart option to interfaces
Date: Mon, 28 Feb 2022 19:32:12 +0000
Message-ID: <162219.rc816189885@nixpkgs.nixlore.dev>
In-Reply-To: <162219.patch.40e130668aa9@nixpkgs.nixlore.dev>
References: <162219@nixpkgs.nixlore.dev> <162219.patch.40e130668aa9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162219#discussion_r816189885
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wg-quick.nix b/nixos/modules/services/networking/wg-quick.nix
> @@ -247,7 +254,7 @@ let
>          description = "wg-quick WireGuard Tunnel - ${name}";
>          requires = [ "network-online.target" ];
>          after = [ "network.target" "network-online.target" ];
> -        wantedBy = [ "multi-user.target" ];
> +        wantedBy = if values.autostart then [ "multi-user.target" ] else [];

```suggestion
        wantedBy = optional values.autostart "multi-user.target";
```
