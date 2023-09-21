From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/system-path: convert environment.systemPackages to an attrset
Date: Thu, 21 Sep 2023 22:12:33 +0000
Message-ID: <255086.rc1333649846@nixpkgs.nixlore.dev>
In-Reply-To: <255086.patch.4c10a51fd2bd@nixpkgs.nixlore.dev>
References: <255086@nixpkgs.nixlore.dev> <255086.patch.4c10a51fd2bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255086#discussion_r1333649846
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
> @@ -7,6 +7,118 @@ with lib;
> [...]
> +          outputs = mkOutputs (outputsFor drv);
> +        };
> +
> +      drvToAttrsFolder = acc: drv: lib.recursiveUpdate acc {
> +        "${builtins.unsafeDiscardStringContext drv.drvPath}" = drvToAttrs drv;
> +      };
> +
> +      pkgsToAttrs = lib.foldl' drvToAttrsFolder {};

`recursiveUpdate` is dangerous because it silently overrides values (which indeed can happen here). It shouldn't be necessary if you know the structure. In this case something like this should work:

```nix
pkgsToAttrs = list:
  lib.mapAttrs (name: values:
    if length values > 1 then
      ?
    else
      head values
  ) (lib.groupBy (drv:
    builtins.unsafeDiscardStringContext drv.drvPath
  ) list
```
