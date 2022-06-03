From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/asf: add ipcPasswordFile option, only delete bot configs when managed by nixos, make preStart clearer
Date: Fri, 03 Jun 2022 01:52:58 +0000
Message-ID: <176030.rc888549665@nixpkgs.nixlore.dev>
In-Reply-To: <176030.patch.e438fad5e900@nixpkgs.nixlore.dev>
References: <176030@nixpkgs.nixlore.dev> <176030.patch.e438fad5e900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176030#discussion_r888549665
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/asf.nix b/nixos/modules/services/games/asf.nix
> @@ -202,26 +206,33 @@ respectively `0` because NixOS takes care of updating everything.
> [...]
> -            mkdir -p $out/lib/asf/bots
> -            for i in ${strings.concatStringsSep " " (lists.map (x: "${getName x},${x}") (attrsets.mapAttrsToList mkBot cfg.bots))}; do IFS=",";
> -              set -- $i
> -              ln -s $2 $out/lib/asf/bots/$1
> -            done
> -          ''}/lib/asf/bots/* config/
> +          ${optionalString (cfg.ipcSettings != {}) ''
> +            ln -fs ${createBotsScript}/lib/asf/bots/* config/

```suggestion
            ln -fs ${createBotsScript}/* config/
```
