From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: migrate buildDotnetModule update scripts to use fetch-deps
Date: Fri, 19 Aug 2022 05:25:23 +0000
Message-ID: <187359.rc949811661@nixpkgs.nixlore.dev>
In-Reply-To: <187359.patch.efd92e7fd779@nixpkgs.nixlore.dev>
References: <187359@nixpkgs.nixlore.dev> <187359.patch.efd92e7fd779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187359#discussion_r949811661
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
> @@ -138,25 +138,49 @@ in stdenvNoCC.mkDerivation (args // {
> [...]
> +      export PATH="${lib.makeBinPath [ coreutils dotnet-sdk nuget-to-nix ]}":$PATH
>  
> +      deps_file="$(realpath "''${1:-/tmp/${pname}-deps.nix}")"
>        cd "$(dirname "''${BASH_SOURCE[0]}")"
>  
> +      while (( $# > 0 )); do
> +        case "$1" in
> +          --post-unpack)

Seeing what you use this flag for, I dont think its needed. I encountered a similar problem in `eventstore` - thats why I changed the update script to use `srcOnly`.

Then, if you put the post unpack changes in the `postPatch` hook, they will modify the source used by both the update script and the actual build. Then we have the added benefit of deduplication.

Unless I missed something, all usages of `--post-unpack` can be put in `postPatch`
