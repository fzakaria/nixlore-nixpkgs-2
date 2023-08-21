From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/modules: Add timetagger service
Date: Mon, 21 Aug 2023 02:12:23 +0000
Message-ID: <250356.rc1299507552@nixpkgs.nixlore.dev>
In-Reply-To: <250356.patch.6843a398fac8@nixpkgs.nixlore.dev>
References: <250356@nixpkgs.nixlore.dev> <250356.patch.6843a398fac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250356#discussion_r1299507552
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/timetagger.nix b/nixos/modules/services/web-apps/timetagger.nix
> @@ -0,0 +1,79 @@
> [...]
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs.timetagger;
> +        defaultText = literalExpression "pkgs.timetagger";
> +        description = mdDoc "Timetagger package to use.";
> +      };
> +
> +      user = mkOption {

Use systemd dynamic user if possible.  See https://github.com/NixOS/nixpkgs/blob/e6c2d5cbcef4da97762d0c81655dda37978c66b4/nixos/modules/misc/ids.nix#L4-L10
