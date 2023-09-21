From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/system-path: convert environment.systemPackages to an attrset
Date: Thu, 21 Sep 2023 22:20:54 +0000
Message-ID: <255086.rc1333654589@nixpkgs.nixlore.dev>
In-Reply-To: <255086.rc1333649846@nixpkgs.nixlore.dev>
References: <255086@nixpkgs.nixlore.dev> <255086.rc1333649846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255086#discussion_r1333654589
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

Alternatively to @roberth's idea of using the `drvPath` as the attribute name, we could also generate attribute names from the list index, such that you can't even get a stable index to override. This would at least avoid the somewhat ugly `unsafeDiscardStringContext` and attribute names.
