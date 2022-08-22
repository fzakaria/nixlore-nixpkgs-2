From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: migrate buildDotnetModule update scripts to use fetch-deps
Date: Mon, 22 Aug 2022 20:07:20 +0000
Message-ID: <187359.rc951864881@nixpkgs.nixlore.dev>
In-Reply-To: <187359.rc949811661@nixpkgs.nixlore.dev>
References: <187359@nixpkgs.nixlore.dev> <187359.rc949811661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187359#discussion_r951864881
X-GitHub-Login: IvarWithoutBones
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

I had completely forgotten about that :sweat_smile: 

I reverted those changes, it indeed was not required at all. The only derivation that used it (`omnisharp-roslyn`) already worked out of the box.
