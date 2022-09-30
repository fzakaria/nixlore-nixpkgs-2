From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] dotnet: fix some problems with nuget-to-nix and make it deterministic
Date: Fri, 30 Sep 2022 14:30:13 +0000
Message-ID: <193033.rc984657494@nixpkgs.nixlore.dev>
In-Reply-To: <193033.rc984356285@nixpkgs.nixlore.dev>
References: <193033@nixpkgs.nixlore.dev> <193033.rc984356285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193033#discussion_r984657494
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/dotnet-modules/python-language-server/default.nix b/pkgs/development/dotnet-modules/python-language-server/default.nix
> @@ -25,6 +26,8 @@ buildDotnetModule rec {
>    dotnet-sdk = dotnetCorePackages.sdk_3_1;
>    dotnet-runtime = dotnetCorePackages.runtime_3_1;
>  
> +  dotnetRestoreFlags = [ "--runtime ${dotnet-sdk.systemToDotnetRid stdenvNoCC.targetPlatform.system}" ];

I actually did try that locally: https://github.com/corngood/nixpkgs/commit/204c2998506152d0c1d4a744ad1f6dbf51233c33

It breaks a bunch of packages: https://gist.github.com/corngood/902393ad085e7b2d447e52b877dbfde3

I still think it's a good idea, but I'm not sure it can be done universally due to all the hacky stuff projects do with properties.  For example:

> /nix/store/byipzqmp760qz1nj0cncvjln1zpdd6xa-dotnet-sdk-6.0.401/sdk/6.0.401/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.FrameworkReferenceResolution.targets(90,5): error NETSDK1083: The specified RuntimeIdentifier 'linux-x64;linux-x64' is not recognized. [/build/source/osu.Game.Rulesets.Catch/osu.Game.Rulesets.Catch.csproj]
