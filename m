From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasabibackend: 1.1.12 -> 1.1.13.0, use buildDotnetModule
Date: Fri, 31 Dec 2021 13:10:20 +0000
Message-ID: <152843.rc777002417@nixpkgs.nixlore.dev>
In-Reply-To: <152843.rc776965765@nixpkgs.nixlore.dev>
References: <152843@nixpkgs.nixlore.dev> <152843.rc776965765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152843#discussion_r777002417
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/wasabibackend/default.nix b/pkgs/applications/blockchains/wasabibackend/default.nix
> @@ -1,95 +1,45 @@
> [...]
> +  nugetDeps = ./deps.nix;
>  
> -  buildPhase = ''
> -    export HOME=$(mktemp -d)
> -    export DOTNET_CLI_TELEMETRY_OPTOUT=1
> -    export DOTNET_SKIP_FIRST_TIME_EXPERIENCE=1
> -    export DOTNET_ROOT="${dotnet-sdk}/bin"
> +  dotnet-sdk = dotnetCorePackages.sdk_6_0;

Their master is already at Wasabi 2.x which is fundamentally different to what we are packaging here (v 1.x).

Readme from the `v1.1.13.0` tag mentions SDK 3.1: https://github.com/zkSNACKs/WalletWasabi/blob/v1.1.13.0/README.md
