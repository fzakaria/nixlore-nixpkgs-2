From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dotnet: improve rid handling
Date: Fri, 07 Oct 2022 08:03:09 +0000
Message-ID: <194276.rc989808938@nixpkgs.nixlore.dev>
In-Reply-To: <194276.rc986152844@nixpkgs.nixlore.dev>
References: <194276@nixpkgs.nixlore.dev> <194276.rc986152844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194276#discussion_r989808938
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
> @@ -163,11 +158,10 @@ stdenvNoCC.mkDerivation (args // {
>          # That causes conflicts. To circumvent it we remove all occurances of the flag.
>          flags =
>            let
> -            hasRid = flag: lib.any (v: v) (map (rid: lib.hasInfix rid flag) (lib.attrValues dotnet-sdk.runtimeIdentifierMap));
> +            isRuntime = flag: lib.hasPrefix "--runtime" flag;

I used the solution of relying on `runtimeIdentifiersMap` because there are many ways to pass them to dotnet, I figured this would be a bit more reliable. You could also pass one using an msbuild style flag, or the `-r` prefix, etc.

In my opinion relying on `dotnetCorePackages` is not a big deal since we don't propagate any of its outputs.
