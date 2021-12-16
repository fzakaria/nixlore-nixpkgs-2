From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/archisteamfarm: init; ASF-ui: init; ArchiSteamFarm: 5.1.5.3 -> 5.2.0.10 & fix build on aarch-64
Date: Thu, 16 Dec 2021 18:35:39 +0000
Message-ID: <148541.rc770810382@nixpkgs.nixlore.dev>
In-Reply-To: <148541.rc770496047@nixpkgs.nixlore.dev>
References: <148541@nixpkgs.nixlore.dev> <148541.rc770496047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148541#discussion_r770810382
X-GitHub-Login: legendofmiracles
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

Wait no, this doesn't work. What if the user gets rid of his IPC config or of one of his bots, then they wouldn't be removed.
