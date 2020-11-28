From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eddie-ui: init at 2.20.0
Date: Sat, 28 Nov 2020 02:55:05 +0000
Message-ID: <105195.rc531825919@nixpkgs.nixlore.dev>
In-Reply-To: <105195.patch.cce47ea218bf@nixpkgs.nixlore.dev>
References: <105195@nixpkgs.nixlore.dev> <105195.patch.cce47ea218bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105195#discussion_r531825919
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/eddie-ui/default.nix b/pkgs/applications/networking/eddie-ui/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +    # Compile C sources (Tray)
> +    export NIX_CFLAGS_COMPILE="$(< ${clang}/nix-support/libcxx-cxxflags) $NIX_CFLAGS_COMPILE" # without this can't find stdlib.h
> +    cd src/UI.GTK.Linux.Tray
> +    substituteInPlace CMakeLists.txt --replace '/var/empty/include/libappindicator-0.1' '${libappindicator-gtk2.dev}/include/libappindicator-0.1';
> +    ./build-$arch.sh
> +    cd ../..
> +    # Compile C sources
> +    sed -i '35 s/-static//' src/App.CLI.Linux.Elevated/build.sh # doesn't build with '-static' option

This is usually done in postPatch.
