From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/archisteamfarm: init; ASF-ui: init; ArchiSteamFarm: 5.1.5.3 -> 5.2.0.10 & fix build on aarch-64
Date: Fri, 10 Dec 2021 01:15:06 +0000
Message-ID: <148541.rc766272332@nixpkgs.nixlore.dev>
In-Reply-To: <148541.rc762431865@nixpkgs.nixlore.dev>
References: <148541@nixpkgs.nixlore.dev> <148541.rc762431865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148541#discussion_r766272332
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/asf.nix b/nixos/modules/services/games/asf.nix
> @@ -0,0 +1,200 @@
> [...]
> +        };
> +
> +        preStart = ''
> +          set -x
> +          # we remove config to have no complexity when creating the required files/directories
> +          mkdir config || true
> +          rm -rf config/*.json
> +          rm -rf www

Î think we would need to build a derivation for that.
