From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages.cudatoolkit: switch to autoPatchelf
Date: Mon, 27 Jun 2022 20:28:47 +0000
Message-ID: <178440.rc907770989@nixpkgs.nixlore.dev>
In-Reply-To: <178440.patch.15848ffa429c@nixpkgs.nixlore.dev>
References: <178440@nixpkgs.nixlore.dev> <178440.patch.15848ffa429c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178440#discussion_r907770989
X-GitHub-Login: samuela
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

What is the `placeholder` function doing? Where is it defined?
