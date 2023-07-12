From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lomiri.geonames: init at 0.3.0
Date: Wed, 12 Jul 2023 07:24:25 +0000
Message-ID: <241259.rc1260720759@nixpkgs.nixlore.dev>
In-Reply-To: <241259.rc1260303878@nixpkgs.nixlore.dev>
References: <241259@nixpkgs.nixlore.dev> <241259.rc1260303878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241259#discussion_r1260720759
X-GitHub-Login: OPNA2608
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

Switched to setting `CMAKE_CROSSCOMPILING_EMULATOR`, confirmed that it works by cross-compiling for armv7l-linux.

Ideally upstream will address this with a proper fix Soon:tm:, either for or after the 22.04 release of ubtouch.
