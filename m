From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages.cudatoolkit: switch to autoPatchelf
Date: Sat, 01 Apr 2023 22:32:15 +0000
Message-ID: <178440.rc1155188795@nixpkgs.nixlore.dev>
In-Reply-To: <178440.rc907770989@nixpkgs.nixlore.dev>
References: <178440@nixpkgs.nixlore.dev> <178440.rc907770989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178440#discussion_r1155188795
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/common.nix b/pkgs/development/compilers/cudatoolkit/common.nix
> @@ -53,12 +62,76 @@ stdenv.mkDerivation rec {
> [...]
> +
> +  # Prepended to runpaths by autoPatchelf.
> +  # The order inherited from older rpath preFixup code
>    runtimeDependencies = [
> -    ncurses5 expat python27 zlib glibc
> -    xorg.libX11 xorg.libXext xorg.libXrender xorg.libXt xorg.libXtst xorg.libXi xorg.libXext
> -    gtk2 glib fontconfig freetype unixODBC alsa-lib
> +    (placeholder "lib")

That is a builtin function of derivation which returns what the path of that output will be in nix code. In bash you could just write ``$lib``.
