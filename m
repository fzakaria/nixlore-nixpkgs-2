From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ArchiSteamFarm: 4.3.1.0 -> 5.1.5.3, use buildDotnetModule
Date: Fri, 05 Nov 2021 14:44:30 +0000
Message-ID: <144424.rc743723315@nixpkgs.nixlore.dev>
In-Reply-To: <144424.patch.c58d51d6f6be@nixpkgs.nixlore.dev>
References: <144424@nixpkgs.nixlore.dev> <144424.patch.c58d51d6f6be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144424#discussion_r743723315
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ArchiSteamFarm/updater.sh b/pkgs/applications/misc/ArchiSteamFarm/updater.sh
> @@ -0,0 +1,34 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl jq common-updater-scripts nuget-to-nix dotnet-sdk_5
> +set -eo pipefail
> +cd "$(dirname "${BASH_SOURCE[0]}")"
> +
> +deps_file="$(realpath "./deps.nix")"
> +
> +new_version="$(curl -s "https://api.github.com/repos/JustArchiNET/ArchiSteamFarm/releases?per_page=1" | jq -r '.[0].tag_name')"

This should optional take a GITHUB_TOKEN to not trigger rate limits.
