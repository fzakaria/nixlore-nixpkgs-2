From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {btcpayserver,nbxplorer}: use buildDotnetModule
Date: Thu, 21 Oct 2021 18:16:12 +0000
Message-ID: <142218.rc733936179@nixpkgs.nixlore.dev>
In-Reply-To: <142218.rc733635092@nixpkgs.nixlore.dev>
References: <142218@nixpkgs.nixlore.dev> <142218.rc733635092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142218#discussion_r733936179
X-GitHub-Login: IvarWithoutBones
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

> But I guess that needs to be reflected in `buildDotnetModule` somehow and indicate whether you want to use dotnet-runtime or dotnet-aspnetcore.

I think the way it's done now is fairly intuative, since `dotnet-runtime` always referes to the version of dotnet to use at runtime. `buildDotnetModule` doesn't need to know if it's an aspnetcore or regular runtime, as they share the same implementation.

I can see this being confusing with `pkgs.dotnet-runtime` sharing the same name though, but I don't think that's a huge issue if properly documented.

For now I've applied the fix you suggested, but I'd love some more opinions on this.
