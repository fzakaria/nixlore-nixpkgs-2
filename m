From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: migrate buildDotnetModule update scripts to use fetch-deps
Date: Mon, 29 Aug 2022 23:52:08 +0000
Message-ID: <187359.rc957882322@nixpkgs.nixlore.dev>
In-Reply-To: <187359.rc954216151@nixpkgs.nixlore.dev>
References: <187359@nixpkgs.nixlore.dev> <187359.rc954216151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187359#discussion_r957882322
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

> We should probably have something reusable similar to toRustTarget in our Rust infra to translate a platform name to the .Net Runtime ID.

I wonder what the right location for that would be. Maybe a passthru attribute from the SDK? We could also create a `dotnetPlatform` attribute, could include stuff like `mkNugetSource` as well.
