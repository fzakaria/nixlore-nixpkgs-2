From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-python.python: 2022.11.11881005 -> 2022.15.12711056
Date: Wed, 28 Sep 2022 20:17:18 +0000
Message-ID: <191145.rc982824058@nixpkgs.nixlore.dev>
In-Reply-To: <191145.patch.1dde052d3c8b@nixpkgs.nixlore.dev>
References: <191145@nixpkgs.nixlore.dev> <191145.patch.1dde052d3c8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191145#discussion_r982824058
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/python/default.nix b/pkgs/applications/editors/vscode/extensions/python/default.nix
> @@ -41,7 +48,34 @@ vscode-utils.buildVscodeMarketplaceExtension {
> [...]
> +      -H 'accept: application/json;api-version=3.0-preview.1' \
> +      -H 'content-type: application/json' \
> +      --data-raw '{"filters":[{"criteria":[{"filterType":7,"value":"${mktplcRef.publisher}.${mktplcRef.name}"}]}],"flags":512}')
> +    version=$(echo $api | sed -n -E 's|^.*"version":"([0-9.]+)".*$|\1|p')
> +
> +    if [[ $version != ${mktplcRef.version} ]]; then
> +      tmp=$(mktemp)
> +      curl -Lo $tmp $(echo ${(import ../mktplcExtRefToFetchArgs.nix mktplcRef).url} | sed "s|${mktplcRef.version}|$version|")

I think `curl` should be silent here too.
