From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dotnet: improve rid handling
Date: Mon, 03 Oct 2022 19:37:04 +0000
Message-ID: <194276.rc986152844@nixpkgs.nixlore.dev>
In-Reply-To: <194276.patch.824d40aa0400@nixpkgs.nixlore.dev>
References: <194276@nixpkgs.nixlore.dev> <194276.patch.824d40aa0400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194276#discussion_r986152844
X-GitHub-Login: corngood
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

this seems to be equivalent given what's currently in nixpkgs, and avoids a dependency on dotnetCorePackages, or exposing the list of known rids.
