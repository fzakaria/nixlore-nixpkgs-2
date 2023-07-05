From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lemmy: limit impurity by secrets
Date: Wed, 05 Jul 2023 03:29:13 +0000
Message-ID: <241562.rc1252497722@nixpkgs.nixlore.dev>
In-Reply-To: <241562.patch.6b828c81171a@nixpkgs.nixlore.dev>
References: <241562@nixpkgs.nixlore.dev> <241562.patch.6b828c81171a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241562#discussion_r1252497722
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
> @@ -102,14 +129,14 @@ in
> [...]
> +          database = mapAttrs (name: mkDefault) {
> +            user = "lemmy";
> +            host = "/run/postgresql";
> +            port = 5432;
> +            database = "lemmy";
> +            pool_size = 5;
> +          };
> +        }) // lib.foldlAttrs (acc: option: data: acc // lib.setAttrByPath data.setting { _secret = option; }) {} secrets;

Please use the recursive variant of `//`: `lib.attrsets.recursiveUpdate`.  Otherwise, the whole previous set `database` is updated to `database.uri = { _secret = "..."; }`.

IMO, the second `//` should also be changed to the recursive variant even if it is not needed now.
