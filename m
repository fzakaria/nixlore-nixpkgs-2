From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin: fix arm{,64} compilation
Date: Tue, 28 Jun 2022 20:34:23 +0000
Message-ID: <177902.rc908921720@nixpkgs.nixlore.dev>
In-Reply-To: <177902.patch.6e70d1d303f1@nixpkgs.nixlore.dev>
References: <177902@nixpkgs.nixlore.dev> <177902.patch.6e70d1d303f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177902#discussion_r908921720
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jellyfin/update.sh b/pkgs/servers/jellyfin/update.sh
> @@ -15,23 +15,36 @@ if [[ "$currentVersion" == "$latestVersion" ]]; then
> [...]
> +    mkdir ./nuget_tmp.packages
> +
> +    nugetDepsFile="$realDir/nuget-deps-"$1".nix"
> +
> +    echo "Updating depencies for $1 at $nugetDepsFile"
> +
> +    dotnet restore Jellyfin.Server --packages ./nuget_tmp.packages --runtime linux-"$1"
> +    nuget-to-nix ./nuget_tmp.packages > "$nugetDepsFile"

If you move the `nuget-to-nix` invocation *after* all the various `update_nuget_for_arch` invocations, you can streamline the dependencies by generating only one `deps.nix` file. This file will have all the packages restore for the various RIDs, and will be equivalent to calling `dotnet restore` with multiple RIDS, as referenced by https://github.com/NixOS/nixpkgs/pull/177902#pullrequestreview-1011567105
