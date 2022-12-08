From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dotnet: improve rid handling
Date: Thu, 08 Dec 2022 19:27:01 +0000
Message-ID: <194276.rc1043740454@nixpkgs.nixlore.dev>
In-Reply-To: <194276.rc1043023975@nixpkgs.nixlore.dev>
References: <194276@nixpkgs.nixlore.dev> <194276.rc1043023975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194276#discussion_r1043740454
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
> @@ -90,6 +89,7 @@ let
>  
>    inherit (callPackage ./hooks {
>      inherit dotnet-sdk dotnet-test-sdk disabledTests nuget-source dotnet-runtime runtimeDeps buildType;
> +    runtimeId = dotnetCorePackages.systemToDotnetRid stdenvNoCC.targetPlatform.system;

Yeah, this fixes my use case and should be enough.

I don't see the problem with the `fetch-deps` logic, it should always restore for all platforms specified. Maybe include windows rids in `systemToDotnetRid`? I know nixpkgs has windows targets specified.
