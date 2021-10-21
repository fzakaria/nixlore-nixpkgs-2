From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {btcpayserver,nbxplorer}: use buildDotnetModule
Date: Thu, 21 Oct 2021 13:31:06 +0000
Message-ID: <142218.rc733679508@nixpkgs.nixlore.dev>
In-Reply-To: <142218.rc733635092@nixpkgs.nixlore.dev>
References: <142218@nixpkgs.nixlore.dev> <142218.rc733635092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142218#discussion_r733679508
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

Ah, right. `dotnet-runtime` is meant for desktop apps. For webapps you need to use:

```
dotnet-aspnetcore = dotnetCorePackages.aspnetcore_3_1;
```

But I guess that needs to be reflected in `buildDotnetModule` somehow and indicate whether you want to use `dotnet-runtime` or `dotnet-aspnetcore`.

I guess this can be worked around by using

```
dotnet-runtime = dotnetCorePackages.aspnetcore_3_1;
```

but this sounds a little bit hackish.
