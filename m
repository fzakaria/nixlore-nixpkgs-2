From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Thu, 08 Sep 2022 13:03:37 +0000
Message-ID: <190129.rc965944172@nixpkgs.nixlore.dev>
In-Reply-To: <190129.rc965453660@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev> <190129.rc965453660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#discussion_r965944172
X-GitHub-Login: GGG-KILLER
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

I mean, the wrapper is gonna be created regardless, it'll be created because `DOTNET_ROOT` needs to be set for the compiled binary to work.

These are just the extra args it passes to it when creating it, but it is created regardless in `dotnet-fixup-hook.sh`:
https://github.com/NixOS/nixpkgs/blob/1160060ad4a753d4f376c782fecc1dcc515bd175/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-fixup-hook.sh#L11-L15
