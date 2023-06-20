From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lomiri: init basic development stuff
Date: Tue, 20 Jun 2023 08:40:14 +0000
Message-ID: <236282.rc1234938074@nixpkgs.nixlore.dev>
In-Reply-To: <236282.patch.437e8e07346c@nixpkgs.nixlore.dev>
References: <236282@nixpkgs.nixlore.dev> <236282.patch.437e8e07346c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236282#discussion_r1234938074
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/development/cmake-extras/default.nix b/pkgs/desktops/lomiri/development/cmake-extras/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  postPatch = ''
> +    # We have nothing to build here, no need to depend on a C compiler
> +    substituteInPlace CMakeLists.txt \
> +      --replace 'project(cmake-extras)' 'project(cmake-extras NONE)'
> +
> +    # This is in a function that reverse dependencies use to determine where to install their files to
> +    substituteInPlace src/QmlPlugins/QmlPluginsConfig.cmake \
> +      --replace "\''${CMAKE_INSTALL_LIBDIR}/qt5/qml" "\''${CMAKE_INSTALL_PREFIX}/${qtbase.qtQmlPrefix}"

Looking at this again, QML modules ~~tend to be~~ are sometimes (33/107 `nix-locate --top-level` matches for a QML prefix) placed into the `bin` output of derivations. In my local branch with Lomiri I only used `out` outputs. Maybe this should use `''${CMAKE_INSTALL_BINDIR}/../${qtbase.qtQmlPrefix}` instead?
