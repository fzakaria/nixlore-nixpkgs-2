From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bind: refactor zones from a list to attrset
Date: Mon, 03 May 2021 12:35:17 +0000
Message-ID: <121172.rc625054585@nixpkgs.nixlore.dev>
In-Reply-To: <121172.patch.757a455ddeea@nixpkgs.nixlore.dev>
References: <121172@nixpkgs.nixlore.dev> <121172.patch.757a455ddeea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121172#discussion_r625054585
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
> @@ -8,32 +8,40 @@ let
> [...]
> -      type = types.listOf types.str;
> -      description = "List of servers for inclusion in stub and secondary zones.";
> -    };
> -    slaves = mkOption {
> -      type = types.listOf types.str;
> -      description = "Addresses who may request zone transfers.";
> -      default = [];
> +  bindZoneCoerce = list: builtins.listToAttrs (lib.forEach list (zone: {name = zone.name; value = zone; }));

```suggestion
  bindZoneCoerce = list: builtins.listToAttrs (lib.forEach list (zone: { name = zone.name; value = zone; }));
```
