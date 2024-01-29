From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Mon, 29 Jan 2024 13:48:37 +0000
Message-ID: <190129.rc1469617314@nixpkgs.nixlore.dev>
In-Reply-To: <190129.rc1468789278@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev> <190129.rc1468789278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#discussion_r1469617314
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -934,6 +934,8 @@ with pkgs;
>  
>    dotnetCorePackages = recurseIntoAttrs (callPackage ../development/compilers/dotnet {});
>  
> +  dotnet8Packages = recurseIntoAttrs (callPackage ../development/compilers/dotnet/sdk/8 {});

> Are the binary 8.0 build also available under this name?

No, the new attribute contains only the source built packages.  The way I imagined that working is that the binary ones would be under something like `dotnet8Packages-bin` (I don't love that naming, but it has a precedent).

> And also I wonder what should we do in case we'll want to have multiple minor versions at once (like 8.0 and 8.1), but I don't think something like that will be needed often.

Python does `python311` / `python311Packages`.  I don't really like that because the versions are ambiguous.

Perhaps we should go with `dotnetPackages_8`, and then `dotnetPackages_8_0` if we ever need minor versions?

There are actually quite a few things like that already: `chickenPackages_5`, `rubyPackages_3_1`, `llvmPackages_14`.

We currently do:

```
  dotnet-sdk_6 = dotnetCorePackages.sdk_6_0;
  dotnet-sdk_7 = dotnetCorePackages.sdk_7_0;
  dotnet-sdk_8 = dotnetCorePackages.sdk_8_0;

  dotnet-runtime_6 = dotnetCorePackages.runtime_6_0;
  dotnet-runtime_7 = dotnetCorePackages.runtime_7_0;
  dotnet-runtime_8 = dotnetCorePackages.runtime_8_0;

  dotnet-aspnetcore_6 = dotnetCorePackages.aspnetcore_6_0;
  dotnet-aspnetcore_7 = dotnetCorePackages.aspnetcore_7_0;
  dotnet-aspnetcore_8 = dotnetCorePackages.aspnetcore_8_0;

  dotnet-sdk = dotnetCorePackages.sdk_6_0;
  dotnet-runtime = dotnetCorePackages.runtime_6_0;
  dotnet-aspnetcore = dotnetCorePackages.aspnetcore_6_0;
```

And that could become:

```
  dotnet-sdk_6 = dotnetPackages_6.sdk
  dotnet-sdk_7 = dotnetPackages_7.sdk
  dotnet-sdk_8 = dotnetPackages_8.sdk

  dotnet-runtime_6 = dotnetPackages_6.runtime
  dotnet-runtime_7 = dotnetPackages_7.runtime
  dotnet-runtime_8 = dotnetPackages_8.runtime

  dotnet-aspnetcore_6 = dotnetPackages_6.aspnetcore
  dotnet-aspnetcore_7 = dotnetPackages_7.aspnetcore
  dotnet-aspnetcore_8 = dotnetPackages_8.aspnetcore

  dotnet-sdk = dotnetPackages_6.sdk
  dotnet-runtime = dotnetPackages_6.runtime
  dotnet-aspnetcore = dotnetPackages_6.aspnetcore
```
