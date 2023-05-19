From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/options: nullable mkPackageOption
Date: Fri, 19 May 2023 19:37:14 +0000
Message-ID: <232808.rc1199308084@nixpkgs.nixlore.dev>
In-Reply-To: <232808.patch.4a56b2655ef3@nixpkgs.nixlore.dev>
References: <232808@nixpkgs.nixlore.dev> <232808.patch.4a56b2655ef3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232808#discussion_r1199308084
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -164,19 +166,24 @@ rec {
> [...]
> -        ${if example != null then "example" else null} = literalExpression
> +      } else if nullable then {
> +        default = null;
> +      } else { }) // lib.optionalAttrs (example != null) {
> +        example = literalExpression
>            (if isList example then "pkgs." + concatStringsSep "." example else example);
> -      };
> +      });

This getting way too complicated to go without tests.
