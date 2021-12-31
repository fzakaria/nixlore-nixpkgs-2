From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasabibackend: 1.1.12 -> 1.1.13.0, use buildDotnetModule
Date: Fri, 31 Dec 2021 12:30:35 +0000
Message-ID: <152843.rc776996447@nixpkgs.nixlore.dev>
In-Reply-To: <152843.rc776965765@nixpkgs.nixlore.dev>
References: <152843@nixpkgs.nixlore.dev> <152843.rc776965765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152843#discussion_r776996447
X-GitHub-Login: IvarWithoutBones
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

Their readme suggests using SDK 6, i think this is just another instance of a mismatching SDK and runtime. Happens in other packages as well.
