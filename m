From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: migrate buildDotnetModule update scripts to use fetch-deps
Date: Mon, 22 Aug 2022 20:06:02 +0000
Message-ID: <187359.rc951863952@nixpkgs.nixlore.dev>
In-Reply-To: <187359.rc949670804@nixpkgs.nixlore.dev>
References: <187359@nixpkgs.nixlore.dev> <187359.rc949670804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187359#discussion_r951863952
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
> @@ -138,25 +138,49 @@ in stdenvNoCC.mkDerivation (args // {
> [...]
> -      export PATH="${lib.makeBinPath [ coreutils dotnet-sdk nuget-to-nix ]}"
> +      export PATH="${lib.makeBinPath [ coreutils dotnet-sdk nuget-to-nix ]}":$PATH
>  
> +      deps_file="$(realpath "''${1:-/tmp/${pname}-deps.nix}")"
>        cd "$(dirname "''${BASH_SOURCE[0]}")"
>  
> +      while (( $# > 0 )); do
> +        case "$1" in

Not required anymore.
