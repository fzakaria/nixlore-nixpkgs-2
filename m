From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Thu, 08 Sep 2022 11:54:08 +0000
Message-ID: <190129.rc965859803@nixpkgs.nixlore.dev>
In-Reply-To: <190129.rc965455204@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev> <190129.rc965455204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#discussion_r965859803
X-GitHub-Login: corngood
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

I believe autoPatchelf was running after the package `postFixup`, so the runtime RPATH entries (e.g. icu) were being stripped.
