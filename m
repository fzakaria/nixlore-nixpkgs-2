From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dotnet-sdk: 6.0.301 -> 6.0.400, refactor to streamline dotnet updates
Date: Sat, 06 Aug 2022 21:26:11 +0000
Message-ID: <181512.rc939576997@nixpkgs.nixlore.dev>
In-Reply-To: <181512.rc937984458@nixpkgs.nixlore.dev>
References: <181512@nixpkgs.nixlore.dev> <181512.rc937984458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181512#discussion_r939576997
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/print-hashes.sh b/pkgs/development/compilers/dotnet/print-hashes.sh
> @@ -46,11 +46,117 @@ platform_sources () {
> [...]
> +
> +    local nuget_url="$(curl -f "https://api.nuget.org/v3/index.json" | jq --raw-output '.resources[] | select(."@type" == "PackageBaseAddress/3.0.0")."@id"')"
> +
> +    for pkg in "${pkgs[@]}"; do
> +        local url hash
> +        url="${nuget_url}${pkg,,}/${version,,}/${pkg,,}.${version,,}.nupkg"
> +        hash="$(nix-prefetch-url "$url")"
> +        echo "      (fetchNuGet { pname = \"${pkg}\"; version = \"${version}\"; sha256 = \"${hash}\"; })"

I just brought it up for avoiding code repetition, and in case someone may use a custom version of the SDK, with the dependency packages being in a private nuget repo. This script would break, but `nuget-to-nix` can handle that just fine.

I don't think that's a blocking issue though, since we only package the official SDK.
