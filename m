From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/archisteamfarm: init; ASF-ui: init; ArchiSteamFarm: 5.1.5.3 -> 5.2.0.10 & fix build on aarch-64
Date: Fri, 31 Dec 2021 00:03:30 +0000
Message-ID: <148541.rc776895037@nixpkgs.nixlore.dev>
In-Reply-To: <148541.rc776817882@nixpkgs.nixlore.dev>
References: <148541@nixpkgs.nixlore.dev> <148541.rc776817882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148541#discussion_r776895037
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ArchiSteamFarm/default.nix b/pkgs/applications/misc/ArchiSteamFarm/default.nix
> @@ -5,48 +5,51 @@
> [...]
>    };
>  
> -  dotnet-runtime = dotnetCorePackages.aspnetcore_5_0;
> -  nugetDeps = ./deps.nix;
> +  dotnet-runtime = dotnetCorePackages.aspnetcore_6_0;
> +  dotnet-sdk = dotnetCorePackages.sdk_6_0;
> +
> +  nugetDeps = if stdenvNoCC.isAarch64 then ./deps-aarch64.nix else ./deps.nix;

I've changed the update script to rely on binfmt to pull in the dotnet for all required architecture, which output the correct dependcies files. The downside of this is that it relies on binfmt + qemu being set up correctly. Although it can easily be enabled, on nixos, with `boot.binfmt.emulatedSystems = [ "aarch64-linux" ];`
