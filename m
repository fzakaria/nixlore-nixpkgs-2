From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] treewide: cmake buildInputs to nativeBuildInputs, minor cleanups
Date: Thu, 31 Dec 2020 07:42:35 +0000
Message-ID: <108022.rc550419736@nixpkgs.nixlore.dev>
In-Reply-To: <108022@nixpkgs.nixlore.dev>
References: <108022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108022#discussion_r550419736
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/spring/default.nix b/pkgs/games/spring/default.nix
> @@ -40,14 +40,13 @@ stdenv.mkDerivation rec {
>                  "-DCMAKE_INSTALL_RPATH_USE_LINK_PATH:BOOL=ON"
>                  "-DPREFER_STATIC_LIBS:BOOL=OFF"];
>  
> -  buildInputs = [ cmake lzma boost libdevil zlib p7zip openal libvorbis freetype SDL2
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ lzma boost libdevil zlib p7zip openal libvorbis freetype SDL2
>      xorg.libX11 xorg.libXcursor libGLU libGL glew asciidoc libxslt docbook_xsl curl makeWrapper
>      docbook_xsl_ns systemd libunwind which minizip ]

makeWrapper and probably which belongs into native.
