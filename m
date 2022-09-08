From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Thu, 08 Sep 2022 05:34:28 +0000
Message-ID: <190129.rc965517542@nixpkgs.nixlore.dev>
In-Reply-To: <190129.r1100018010@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev> <190129.r1100018010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#discussion_r965517542
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/omnisharp-roslyn/default.nix b/pkgs/development/tools/omnisharp-roslyn/default.nix
> @@ -35,14 +35,14 @@ buildDotnetModule rec {
>      "-property:AssemblyVersion=${version}.0"
>      "-property:FileVersion=${version}.0"
>      "-property:InformationalVersion=${version}"
> -    "-property:RuntimeFrameworkVersion=6.0.0-preview.7.21317.1"
> +    "-property:RuntimeFrameworkVersion=6.0.8"

If we're gonna replace what's in the omnisharp-roslyn build here we can just interpolate the sdk version here:
```suggestion
    "-property:RuntimeFrameworkVersion=${dotnet-sdk.version}"
```
