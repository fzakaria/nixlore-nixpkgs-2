From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dotnet: improve rid handling
Date: Sun, 11 Dec 2022 18:18:25 +0000
Message-ID: <194276.rc1045276515@nixpkgs.nixlore.dev>
In-Reply-To: <194276.rc1043020145@nixpkgs.nixlore.dev>
References: <194276@nixpkgs.nixlore.dev> <194276.rc1043020145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194276#discussion_r1045276515
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
> @@ -73,6 +71,7 @@
>  , buildType ? "Release"
>    # If set to true, builds the application as a self-contained - removing the runtime dependency on dotnet
>  , selfContainedBuild ? false
> +, useAppHost ? true

If you can't disable this, when you try to build a project using netcoreapp2.0 (e.g. newtonsoft-json 11, which is still commonly used), you get something like:

```
/nix/store/1iwq17ry9s985r1bxyflcca51cpaipvq-dotnet-sdk-5.0.408/sdk/5.0.408/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.RuntimeIdentifierInference.targets(138,5): error NETSDK1068: The framework-dependent application host requires a target framework of at least 'netcoreapp2.1'. [/build/source/Src/Newtonsoft.Json.Tests/Newtonsoft.Json.Tests.csproj]
```
