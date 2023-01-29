From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ms-python.python: 2022.19.13351014 -> 2023.1.10091012
Date: Sun, 29 Jan 2023 17:56:18 +0000
Message-ID: <212111.rc1090022474@nixpkgs.nixlore.dev>
In-Reply-To: <212111.patch.a90089e31c05@nixpkgs.nixlore.dev>
References: <212111@nixpkgs.nixlore.dev> <212111.patch.a90089e31c05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212111#discussion_r1090022474
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/python/default.nix b/pkgs/applications/editors/vscode/extensions/python/default.nix
> @@ -57,14 +57,16 @@ vscode-utils.buildVscodeMarketplaceExtension rec {
> [...]
>  
>      api=$(curl -s 'https://marketplace.visualstudio.com/_apis/public/gallery/extensionquery' \
>        -H 'accept: application/json;api-version=3.0-preview.1' \
>        -H 'content-type: application/json' \
> -      --data-raw '{"filters":[{"criteria":[{"filterType":7,"value":"${mktplcRef.publisher}.${mktplcRef.name}"}]}],"flags":512}')
> -    version=$(echo $api | sed -n -E 's|^.*"version":"([0-9.]+)".*$|\1|p')
> +      --data-raw '{"filters":[{"criteria":[{"filterType":7,"value":"${mktplcRef.publisher}.${mktplcRef.name}"}]}],"flags":16}')
> +    # Find the latest version compatial with stable vscode version

```suggestion
    # Find the latest version compatible with stable vscode version
```
compatial => compatible
