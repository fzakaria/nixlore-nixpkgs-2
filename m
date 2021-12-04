From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/archisteamfarm: init; ASF-ui: init; ArchiSteamFarm: 5.1.5.3 -> 5.2.0.10 & fix build on aarch-64
Date: Sat, 04 Dec 2021 14:28:10 +0000
Message-ID: <148541.rc762431814@nixpkgs.nixlore.dev>
In-Reply-To: <148541.patch.7d1d2fe2f8c9@nixpkgs.nixlore.dev>
References: <148541@nixpkgs.nixlore.dev> <148541.patch.7d1d2fe2f8c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148541#discussion_r762431814
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/asf.nix b/nixos/modules/services/games/asf.nix
> @@ -0,0 +1,200 @@
> [...]
> +          echo -e '${
> +            lib.strings.concatStringsSep "\\n"
> +            (attrsets.mapAttrsToList mkBot cfg.bots)
> +          }' \
> +          | while read -r line; do
> +            name="$(${pkgs.jq}/bin/jq -r .name <<< "$line")"
> +            ${pkgs.jq}/bin/jq -r "del(.name)" <<< "$line" > "config/''${name}".json
> +          done

Can you please comment what/why is going on here? Can't we just generate files at build time instead of using `jq` to parse at runtime?
