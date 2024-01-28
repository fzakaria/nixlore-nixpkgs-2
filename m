From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Sun, 28 Jan 2024 15:38:17 +0000
Message-ID: <190129.rc1468889029@nixpkgs.nixlore.dev>
In-Reply-To: <190129.rc1468789278@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev> <190129.rc1468789278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#discussion_r1468889029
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

I was going for something along the lines of `python3Packages`, but I'm open to alternatives.

I wanted to combine the sdk/runtime/aspnetcore/etc in one place for a given version and (source vs binary).

I could put it all under `dotnetCorePackages.srcBuild`, but:

- I'm not sure if 'dotnetCore' was mean to refer to .NET Core the product, or simply be the core packages for the dotnet ecosystem.  If the former, I think the name is obsolete and it's generally referred to as just 'dotnet' now.  I imagined we'd be able to eventually merge/replace the old `dotnetPackages` with `dotnet8Packages`, and maintain multiple major versions in parallel.  If it's the latter, then I don't mind using the same name, but I don't see anything else in nixpkgs using `...CorePackages`.

- I think the source build should take precedence, e.g. `firefox` vs. `firefox-bin`.

I'm aiming for something where you can do (similar to python) `dotnet8Packages.buildDotnetModule {}` without specifying sdk/runtime, and having the source and binary versions compatible so you could do:  `{ dotnet8Packages = dotnet8Packages-bin; }`

I thought it was best to avoid doing anything to the existing packages in this change.
