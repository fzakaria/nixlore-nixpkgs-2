From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lomiri: init basic development stuff
Date: Mon, 03 Jul 2023 07:39:34 +0000
Message-ID: <236282.rc1250406168@nixpkgs.nixlore.dev>
In-Reply-To: <236282.patch.437e8e07346c@nixpkgs.nixlore.dev>
References: <236282@nixpkgs.nixlore.dev> <236282.patch.437e8e07346c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236282#discussion_r1250406168
X-GitHub-Login: wineee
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
> +      --replace "\''${CMAKE_INSTALL_LIBDIR}/qt5/qml" "\''${CMAKE_INSTALL_BINDIR}/../${qtbase.qtQmlPrefix}"

```suggestion
      --replace "\''${CMAKE_INSTALL_LIBDIR}/qt5/qml" "\''${CMAKE_INSTALL_PREFIX}/${qtbase.qtQmlPrefix}"
```
