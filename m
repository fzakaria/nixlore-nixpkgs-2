From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: migrate buildDotnetModule update scripts to use fetch-deps
Date: Thu, 18 Aug 2022 23:08:17 +0000
Message-ID: <187359.rc949670804@nixpkgs.nixlore.dev>
In-Reply-To: <187359.patch.efd92e7fd779@nixpkgs.nixlore.dev>
References: <187359@nixpkgs.nixlore.dev> <187359.patch.efd92e7fd779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187359#discussion_r949670804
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

I wonder if it'd be useful to add an `--output` flag to set `deps_file` so we dont have any positional arguments. Im a bit conflicted myself seeing how you'll basically always want to pass it. Curious what other people think.

If it is going to be added we would need an error explaining this backwards-incompatibility for derivations outside of nixpkgs. I also think it'd be best to do it in this PR, seeing how pretty much all update scripts are touched already.
