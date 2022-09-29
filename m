From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] dotnet: fix some problems with nuget-to-nix and make it deterministic
Date: Thu, 29 Sep 2022 16:31:05 +0000
Message-ID: <193033.rc983764096@nixpkgs.nixlore.dev>
In-Reply-To: <193033.patch.b60c9fd2fe52@nixpkgs.nixlore.dev>
References: <193033@nixpkgs.nixlore.dev> <193033.patch.b60c9fd2fe52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193033#discussion_r983764096
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh b/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
> @@ -5,42 +5,77 @@ set -euo pipefail
> [...]
> +echo "{ fetchNuGet }: ["
> 
> -  pkg_sha256="$(nix-hash --type sha256 --flat --base32 "$(dirname "$pkg_spec")"/*.nupkg)"
> +cd "$1"
> +for package in *; do
> +  cd "$package"
> +  for version in *; do
> +    id=$(xml sel -t -m //_:package/_:metadata/_:id -v . "$version/$package".nuspec)

I'd prefer for [yq](https://github.com/kislyuk/yq)s `xq` to be used for this. It has the same syntax as `jq` which is used below, making this more accessible to read as the amount of program-specific syntax is reduced.
