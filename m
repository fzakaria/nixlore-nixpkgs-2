From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/archisteamfarm: init; ASF-ui: init; ArchiSteamFarm: 5.1.5.3 -> 5.2.0.10 & fix build on aarch-64
Date: Thu, 16 Dec 2021 12:29:51 +0000
Message-ID: <148541.rc770496047@nixpkgs.nixlore.dev>
In-Reply-To: <148541.patch.7d1d2fe2f8c9@nixpkgs.nixlore.dev>
References: <148541@nixpkgs.nixlore.dev> <148541.patch.7d1d2fe2f8c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148541#discussion_r770496047
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/asf.nix b/nixos/modules/services/games/asf.nix
> @@ -0,0 +1,233 @@
> [...]
> +        preStart = ''
> +          mkdir -p config
> +
> +          # we remove config to have no complexity when creating the required files/directories
> +          rm -rf config/{*.json,*.config}
> +          rm -rf www
> +
> +          ln -s ${asf-config} config/ASF.json

Would anything be improved if we used ``ln -sf ...`` instead of ``rm ...; ln -s ...``?
