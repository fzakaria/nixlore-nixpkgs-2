From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentabletdriver: misc improvements to package/module
Date: Fri, 01 Jan 2021 21:20:46 +0000
Message-ID: <108131.rc550808290@nixpkgs.nixlore.dev>
In-Reply-To: <108131.patch.0a1493646698@nixpkgs.nixlore.dev>
References: <108131@nixpkgs.nixlore.dev> <108131.patch.0a1493646698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108131#discussion_r550808290
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/opentabletdriver/default.nix b/pkgs/tools/X11/opentabletdriver/default.nix
> @@ -119,24 +116,23 @@ stdenv.mkDerivation rec {
>          --set DOTNET_ROOT "${dotnet-netcore}" \
>          --suffix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeDeps}"
>  
> -    mkdir -p $out/share/{applications,pixmaps}
> -
> -    cp -r $src/OpenTabletDriver.UX/Assets/* $out/share/pixmaps
> +    mkdir -p $out/lib/OpenTabletDriver
> +    cp -rv ./OpenTabletDriver/Configurations $out/lib/OpenTabletDriver

`install` doesn't support recursive directory copy.
