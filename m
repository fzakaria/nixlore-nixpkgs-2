From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bind: refactor zones from a list to attrset
Date: Mon, 03 May 2021 17:56:24 +0000
Message-ID: <121172.rc625260080@nixpkgs.nixlore.dev>
In-Reply-To: <121172.patch.757a455ddeea@nixpkgs.nixlore.dev>
References: <121172@nixpkgs.nixlore.dev> <121172.patch.757a455ddeea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121172#discussion_r625260080
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
> @@ -84,7 +89,7 @@ let
>                  ${extraConfig}
>                };
>              '')
> -          cfg.zones }
> +          (mapAttrsToList (n: v: v) cfg.zones) }

```suggestion
          (attrValues cfg.zones) }
```
