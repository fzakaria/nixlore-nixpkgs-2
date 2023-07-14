From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lomiri.geonames: init at 0.3.0
Date: Fri, 14 Jul 2023 07:58:16 +0000
Message-ID: <241259.rc1263426490@nixpkgs.nixlore.dev>
In-Reply-To: <241259.rc1260303878@nixpkgs.nixlore.dev>
References: <241259@nixpkgs.nixlore.dev> <241259.rc1260303878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241259#discussion_r1263426490
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/development/geonames/default.nix b/pkgs/desktops/lomiri/development/geonames/default.nix
> @@ -0,0 +1,117 @@
> [...]
> +    substituteInPlace doc/reference/CMakeLists.txt \
> +      --replace "\''${CMAKE_INSTALL_DATADIR}/gtk-doc/html/\''${PROJECT_NAME}" "\''${CMAKE_INSTALL_DOCDIR}"
> +    substituteInPlace demo/CMakeLists.txt \
> +      --replace 'RUNTIME DESTINATION bin' 'RUNTIME DESTINATION ''${CMAKE_INSTALL_BINDIR}'
> +  '' + lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
> +    # Built for hostPlatform, executed during build
> +    substituteInPlace src/CMakeLists.txt \
> +      --replace 'COMMAND mkdb' 'COMMAND ${stdenv.hostPlatform.emulator buildPackages} mkdb'

things like `CMAKE_INSTALL_DOCDIR`/`CMAKE_INSTALL_BINDIR` should be upstreamable
