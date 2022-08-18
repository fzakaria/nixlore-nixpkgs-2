From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: init 7.0
Date: Thu, 18 Aug 2022 21:52:59 +0000
Message-ID: <187133.rc949632915@nixpkgs.nixlore.dev>
In-Reply-To: <187133.rc949591771@nixpkgs.nixlore.dev>
References: <187133@nixpkgs.nixlore.dev> <187133.rc949591771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187133#discussion_r949632915
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/update.sh b/pkgs/development/compilers/dotnet/update.sh
> @@ -89,6 +89,43 @@ sdk_packages () {
> [...]
> +    local nuget_url="$(curl -f "https://api.nuget.org/v3/index.json" | jq --raw-output '.resources[] | select(."@type" == "PackageBaseAddress/3.0.0")."@id"')"
> +
> +    for pkg in "${pkgs[@]}"; do
> +        local url hash
> +        url="${nuget_url}${pkg,,}/${version,,}/${pkg,,}.${version,,}.nupkg"
> +        hash="$(nix-prefetch-url "$url")"
> +        echo "      (fetchNuGet { pname = \"${pkg}\"; version = \"${version}\"; sha256 = \"${hash}\"; })"
> +    done

Fixed
