From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: migrate buildDotnetModule update scripts to use fetch-deps
Date: Wed, 24 Aug 2022 19:26:00 +0000
Message-ID: <187359.rc954216151@nixpkgs.nixlore.dev>
In-Reply-To: <187359.patch.a493fe08cf84@nixpkgs.nixlore.dev>
References: <187359@nixpkgs.nixlore.dev> <187359.patch.a493fe08cf84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187359#discussion_r954216151
X-GitHub-Login: SuperSandro2000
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

We shouldn't just fallback to x64. We should also check that and error if the platform is anything else.
