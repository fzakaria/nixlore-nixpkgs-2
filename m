From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ArchiSteamFarm: 4.3.1.0 -> 5.1.5.3, use buildDotnetModule
Date: Sat, 13 Nov 2021 12:40:16 +0000
Message-ID: <145542.rc748719875@nixpkgs.nixlore.dev>
In-Reply-To: <145542.patch.5a633507c23e@nixpkgs.nixlore.dev>
References: <145542@nixpkgs.nixlore.dev> <145542.patch.5a633507c23e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145542#discussion_r748719875
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ArchiSteamFarm/updater.sh b/pkgs/applications/misc/ArchiSteamFarm/updater.sh
> @@ -0,0 +1,36 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl gnused jq common-updater-scripts nuget-to-nix dotnet-sdk_5
> +set -eo pipefail
> +cd "$(dirname "${BASH_SOURCE[0]}")"
> +
> +deps_file="$(realpath ./deps.nix)"
> +
> +new_version="$(curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} -s "https://api.github.com/repos/JustArchiNET/ArchiSteamFarm/releases" | jq -r  'map(select(.prerelease == false)) | .[0].tag_name')"

Nice that you remembered to add this 👍🏼
