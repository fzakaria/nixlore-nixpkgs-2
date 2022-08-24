From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: migrate buildDotnetModule update scripts to use fetch-deps
Date: Wed, 24 Aug 2022 19:27:14 +0000
Message-ID: <187359.rc954217438@nixpkgs.nixlore.dev>
In-Reply-To: <187359.patch.efd92e7fd779@nixpkgs.nixlore.dev>
References: <187359@nixpkgs.nixlore.dev> <187359.patch.efd92e7fd779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187359#discussion_r954217438
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
> @@ -135,43 +151,78 @@ in stdenvNoCC.mkDerivation (args // {
> [...]
> +
> +      # Used to restore dependencies for all platforms supported by the package
> +      systemToDotnetRid = {
> +        "x86_64-linux" = "linux-x64";
> +        "aarch64-linux" = "linux-arm64";
> +        "x86_64-darwin" = "osx-x64";
> +        "aarch64-darwin" = "osx-arm64";
> +      };

Lets add an throw unsupported system just to be safe.
