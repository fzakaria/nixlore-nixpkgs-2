From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Thu, 08 Sep 2022 11:59:24 +0000
Message-ID: <190129.rc965864716@nixpkgs.nixlore.dev>
In-Reply-To: <190129.rc965455204@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev> <190129.rc965455204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#discussion_r965864716
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/build-dotnet.nix b/pkgs/development/compilers/dotnet/build-dotnet.nix
> @@ -53,7 +66,7 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [
>      makeWrapper
> -  ] ++ lib.optional stdenv.isLinux autoPatchelfHook;
> +  ];

Maybe we should replace it with our own `patchelf` loop then? Something similar to what you did with the `find`, `isELF` and etc. elsewhere

I don't know what implications removing `autoPatchelfHook` but not modifying anything else could have... I'm not sure if any binaries other than the ones already being patched in `postFixup` were being patched as a side effect
