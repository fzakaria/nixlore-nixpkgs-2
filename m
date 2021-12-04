From: "JustArchi" <JustArchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/archisteamfarm: init; ASF-ui: init; ArchiSteamFarm: 5.1.5.3 -> 5.2.0.10 & fix build on aarch-64
Date: Sat, 04 Dec 2021 16:19:13 +0000
Message-ID: <148541.rc762441393@nixpkgs.nixlore.dev>
In-Reply-To: <148541.rc762431814@nixpkgs.nixlore.dev>
References: <148541@nixpkgs.nixlore.dev> <148541.rc762431814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148541#discussion_r762441393
X-GitHub-Login: JustArchi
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

@aanderse It benefits all users, and I'm always happy to further enhance the program if possible. Actually there was like one or two other things that I was happy to take care of, for example runtime-evaluation of `~` in `ASF_PATH` variable, it's **[also used](https://github.com/NixOS/nixpkgs/pull/148541/files#diff-468e877816ca65cdd4bcb06eb11e6969932f80c4e96bafdd8993ff513f499180R38)** in your package :slightly_smiling_face:.
