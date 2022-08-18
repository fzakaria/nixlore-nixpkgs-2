From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: init 7.0
Date: Thu, 18 Aug 2022 20:54:04 +0000
Message-ID: <187133.rc949591771@nixpkgs.nixlore.dev>
In-Reply-To: <187133.patch.f50bf5864827@nixpkgs.nixlore.dev>
References: <187133@nixpkgs.nixlore.dev> <187133.patch.f50bf5864827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187133#discussion_r949591771
X-GitHub-Login: IvarWithoutBones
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

I think this logic should get extracted to its own function to avoid code repitition and mirror potential changes automatically.
