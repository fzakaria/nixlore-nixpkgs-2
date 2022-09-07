From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: migrate buildDotnetModule update scripts to use fetch-deps
Date: Wed, 07 Sep 2022 20:58:08 +0000
Message-ID: <187359.rc965291822@nixpkgs.nixlore.dev>
In-Reply-To: <187359.rc954216151@nixpkgs.nixlore.dev>
References: <187359@nixpkgs.nixlore.dev> <187359.rc954216151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187359#discussion_r965291822
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ArchiSteamFarm/default.nix b/pkgs/applications/misc/ArchiSteamFarm/default.nix
> @@ -23,7 +23,10 @@ buildDotnetModule rec {
>  
>    dotnet-runtime = dotnetCorePackages.aspnetcore_6_0;
>  
> -  nugetDeps = if stdenvNoCC.isAarch64 then ./deps-aarch64-linux.nix else ./deps-x86_64-linux.nix;
> +  nugetDeps = ./deps.nix;
> +
> +  # Without this dotnet attempts to restore for Windows targets, which it cannot find the dependencies for
> +  dotnetRestoreFlags = [ "--runtime linux-${if stdenvNoCC.hostPlatform.isAarch64 then "arm64" else "x64"}" ];

Added it to the SDK for now.
