From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Thu, 08 Sep 2022 02:32:49 +0000
Message-ID: <190129.rc965447706@nixpkgs.nixlore.dev>
In-Reply-To: <190129.patch.043eab9a5ac2@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev> <190129.patch.043eab9a5ac2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#discussion_r965447706
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
> @@ -27,4 +27,14 @@ rec {
>    sdk_2_1 = throw "Dotnet SDK 2.1 is EOL, please use 3.1 (LTS), 5.0 (Current) or 6.0 (LTS)";
>    sdk_2_2 = throw "Dotnet SDK 2.2 is EOL, please use 3.1 (LTS), 5.0 (Current) or 6.0 (LTS)";
>    sdk_3_0 = throw "Dotnet SDK 3.0 is EOL, please use 3.1 (LTS), 5.0 (Current) or 6.0 (LTS)";
> +
> +  sdk = callPackage ./sdk { inherit (buildAttrs) buildNetSdk; };
> +  # TODO: split these up
> +  runtime = sdk;
> +  aspnetcore = sdk;

I do not think this is a proper solution to the problem, as the SDK takes up considerably more disk space than the runtime.

Also not having the version suffixes makes things much harder to reason about and less self-descriptive.
It also makes using this a breaking change when we add a new .NET version (and they *do* have breaking changes between versions).

Maybe this should just replace the existing `dotnet_6_0` below instead of being an extra one.
