From: "JCapucho" <JCapucho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin: fix arm{,64} compilation
Date: Fri, 01 Jul 2022 21:54:33 +0000
Message-ID: <177902.rc912266493@nixpkgs.nixlore.dev>
In-Reply-To: <177902.rc908921720@nixpkgs.nixlore.dev>
References: <177902@nixpkgs.nixlore.dev> <177902.rc908921720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177902#discussion_r912266493
X-GitHub-Login: JCapucho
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

Thanks for the suggestion, it greatly simplifies the changes
