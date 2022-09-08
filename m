From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Thu, 08 Sep 2022 12:57:20 +0000
Message-ID: <190129.rc965937532@nixpkgs.nixlore.dev>
In-Reply-To: <190129.rc965453660@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev> <190129.rc965453660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#discussion_r965937532
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
> @@ -121,9 +118,10 @@ in stdenvNoCC.mkDerivation (args // {
> [...]
>  
> -  makeWrapperArgs = args.makeWrapperArgs or [ ] ++ [
> -    "--prefix LD_LIBRARY_PATH : ${dotnet-sdk.icu}/lib"
> -  ];
> +  makeWrapperArgs =
> +    args.makeWrapperArgs or [ ] ++
> +    lib.optional (dotnet-sdk ? icu)
> +      "--prefix LD_LIBRARY_PATH : ${dotnet-sdk.icu}/lib";

The way it's being used here is basically to decide if we even need to create a wrapper for outputs from dotnet.  Perhaps we could put something in the sdk to abstract whatever wrapping is required.
