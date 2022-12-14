From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dotnet: improve rid handling
Date: Wed, 14 Dec 2022 18:02:36 +0000
Message-ID: <194276.rc1048794828@nixpkgs.nixlore.dev>
In-Reply-To: <194276.patch.824d40aa0400@nixpkgs.nixlore.dev>
References: <194276@nixpkgs.nixlore.dev> <194276.patch.824d40aa0400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194276#discussion_r1048794828
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
> @@ -90,6 +93,10 @@ let
>  
>    inherit (callPackage ./hooks {
>      inherit dotnet-sdk dotnet-test-sdk disabledTests nuget-source dotnet-runtime runtimeDeps buildType;
> +    runtimeId =
> +      if runtimeId != null
> +      then [ runtimeId ]

why is it put into an array?
