From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/archisteamfarm: init; ASF-ui: init; ArchiSteamFarm: 5.1.5.3 -> 5.2.0.10 & fix build on aarch-64
Date: Sun, 05 Dec 2021 00:30:09 +0000
Message-ID: <148541.rc762494167@nixpkgs.nixlore.dev>
In-Reply-To: <148541.patch.86f45c7c6f82@nixpkgs.nixlore.dev>
References: <148541@nixpkgs.nixlore.dev> <148541.patch.86f45c7c6f82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148541#discussion_r762494167
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ArchiSteamFarm/web-ui/update.sh b/pkgs/applications/misc/ArchiSteamFarm/web-ui/update.sh
> @@ -0,0 +1,25 @@
> +#!/usr/bin/env nix-shell
> +#! nix-shell -i bash -p nodePackages.node2nix jq curl
> +
> +version=$(nix-instantiate --strict --eval -A ArchiSteamFarm.version | jq -r)
> +ui=$(curl https://api.github.com/repos/JustArchiNET/ArchiSteamFarm/contents/ASF-ui?ref=${version} | jq -r .sha)

Can you please add GITHUB_TOKEN to not run into rate limits that fast?
