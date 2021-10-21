From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {btcpayserver,nbxplorer}: use buildDotnetModule
Date: Thu, 21 Oct 2021 13:03:59 +0000
Message-ID: <142218.rc733654039@nixpkgs.nixlore.dev>
In-Reply-To: <142218.rc733635092@nixpkgs.nixlore.dev>
References: <142218@nixpkgs.nixlore.dev> <142218.rc733635092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142218#discussion_r733654039
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/nbxplorer/default.nix b/pkgs/applications/blockchains/nbxplorer/default.nix
> @@ -24,31 +11,20 @@ stdenv.mkDerivation rec {
> [...]
> -    export DOTNET_SKIP_FIRST_TIME_EXPERIENCE=1
> +  projectFile = "NBXplorer/NBXplorer.csproj";
> +  nugetDeps = ./deps.nix;
>  
> -    nuget sources Add -Name tmpsrc -Source $TMP/nuget
> -    nuget init ${linkFarmFromDrvs "deps" deps} $TMP/nuget
> +  dotnet-sdk = dotnetCorePackages.sdk_3_1;
> +  dotnet-runtime = dotnet-sdk;

It does (in master).

I refactored the packages in https://github.com/NixOS/nixpkgs/pull/139571
