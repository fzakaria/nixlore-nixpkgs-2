From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dotnet-sdk: 6.0.301 -> 6.0.400, refactor to streamline dotnet updates
Date: Tue, 26 Jul 2022 10:55:10 +0000
Message-ID: <181512.rc929820032@nixpkgs.nixlore.dev>
In-Reply-To: <181512.patch.c3c0fa05fbfa@nixpkgs.nixlore.dev>
References: <181512@nixpkgs.nixlore.dev> <181512.patch.c3c0fa05fbfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181512#discussion_r929820032
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/print-hashes.sh b/pkgs/development/compilers/dotnet/print-hashes.sh
> @@ -46,11 +46,116 @@ platform_sources () {
> [...]
> +      "runtime.win-x86.Microsoft.NETCore.DotNetHostResolver" \
> +    )
> +
> +    local nuget_url="$(curl -f "https://api.nuget.org/v3/index.json" | jq --raw-output '.resources[] | select(."@type" == "PackageBaseAddress/3.0.0")."@id"')"
> +
> +    for pkg in "${pkgs[@]}"; do
> +        local url="${nuget_url}${pkg,,}/${version,,}/${pkg,,}.${version,,}.nupkg"
> +        local hash="$(nix-prefetch-url "$url")"

```suggestion
        local url hash
        url="${nuget_url}${pkg,,}/${version,,}/${pkg,,}.${version,,}.nupkg"
        hash="$(nix-prefetch-url "$url")"
```
otherwise shellcheck complains about masking return values
