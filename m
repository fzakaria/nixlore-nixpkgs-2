From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/system-path: convert environment.systemPackages to an attrset
Date: Thu, 21 Sep 2023 22:15:10 +0000
Message-ID: <255086.rc1333651452@nixpkgs.nixlore.dev>
In-Reply-To: <255086.patch.4c10a51fd2bd@nixpkgs.nixlore.dev>
References: <255086@nixpkgs.nixlore.dev> <255086.patch.4c10a51fd2bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255086#discussion_r1333651452
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
> @@ -7,6 +7,118 @@ with lib;
> [...]
> +
> +      drvToAttrsFolder = acc: drv: lib.recursiveUpdate acc {
> +        "${builtins.unsafeDiscardStringContext drv.drvPath}" = drvToAttrs drv;
> +      };
> +
> +      pkgsToAttrs = lib.foldl' drvToAttrsFolder {};
> +
> +      packageByOutPath =

I see you commented in the [other PR](https://github.com/NixOS/nixpkgs/pull/223064) already, but this change should really be done separately
