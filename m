From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Tue, 09 Nov 2021 11:51:33 +0000
Message-ID: <141883.rc745541899@nixpkgs.nixlore.dev>
In-Reply-To: <141883.patch.387e092eb5f0@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.patch.387e092eb5f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r745541899
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix b/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix
> @@ -29,11 +39,160 @@ qtModule {
> [...]
> +    s+="\nset(_''${moduleNAME}_NIX_BIN \"$binEscaped\")/s;"
> +    s+="s/\\\''${_IMPORT_PREFIX}\/(\.\/)?include/\\\''${_''${moduleNAME}_NIX_DEV}\/include/g;"
> +    s+="s/\\\''${_IMPORT_PREFIX}\/(\.\/)?libexec/\\\''${_''${moduleNAME}_NIX_OUT}\/libexec/g;"
> +    s+="s/\\\''${_IMPORT_PREFIX}\/(\.\/)?lib/\\\''${_''${moduleNAME}_NIX_OUT}\/lib/g;" # must come after libexec
> +    s+="s/\\\''${_IMPORT_PREFIX}\/(\.\/)?plugins/\\\''${_''${moduleNAME}_NIX_BIN}\/lib\/qt-${version}\/plugins/g;"
> +    s+="s/\\\''${_IMPORT_PREFIX}\/(\.\/)?bin/\\\''${_''${moduleNAME}_NIX_DEV}\/bin/g;" # qmake ...
> +    s+="s/\\\''${_IMPORT_PREFIX}\/(\.\/)?mkspecs/\\\''${_''${moduleNAME}_NIX_DEV}\/mkspecs/g;"
> +    s+="s/\\\''${_IMPORT_PREFIX}\/(\.\/)?qml/\\\''${_''${moduleNAME}_NIX_OUT}\/lib\/qt-${version}\/lib\/qml/g;"

by patching the `qml` paths, the `qtdeclarative` build is passing
but `libQtQuick.so` is not usable from cmake projects

for example [qtquicktimeline](/home/user/src/nixos/nixpkgs-2021-10-12/nixpkgs/pkgs/development/libraries/qt-6/modules/qtquicktimeline.nix) requires QtQuick

```cmake
cmake_minimum_required(VERSION 3.21)

find_package(Qt6 6.2.1 QUIET CONFIG OPTIONAL_COMPONENTS Quick)

if(NOT TARGET Qt::Quick)
    message(NOTICE "Skipping the build as the condition \"TARGET Qt::Quick\" is not met.")
    return()
endif()

# -> Skipping the build as the condition "TARGET Qt::Quick" is not met.
```

per `cmakeFlags = [ "-DCMAKE_FIND_DEBUG_MODE=TRUE" ];`
this will use `qtbase-6.2.1-dev/lib/cmake/Qt6/Qt6Config.cmake`
but `Qt6Config.cmake` cannot find `qtdeclarative`

`CMAKE_LIBRARY_PATH` has `qtdeclarative-6.2.1/lib`
`CMAKE_PREFIX_PATH` has `qtdeclarative-6.2.1-dev/lib/cmake`

&rarr; patch `qtbase-6.2.1-dev/lib/cmake/Qt6/Qt6Config.cmake` to use these paths
(ideally this patch should be upstreamed to qtbase)

```cmake
# qtbase-6.2.1-dev/lib/cmake/Qt6/Qt6Config.cmake

    find_package(Qt6${module}
        ${Qt6_FIND_VERSION}
        ${_Qt6_FIND_PARTS_QUIET}
        PATHS
            ${_qt_cmake_dir}
            ${_qt_additional_packages_prefix_paths}
            ${QT_EXAMPLES_CMAKE_PREFIX_PATH}
            ${__qt_find_package_host_qt_path}
        ${__qt_use_no_default_path_for_qt_packages}
    )
```

with `cmakeFlags = [ "--trace-expand" ];` evals to

```cmake
find_package(Qt6Quick
  6.2.1
  QUIET
  PATHS
    /nix/store/i9vknhf60qi16k64h5zspmq6ysiijym4-qtbase-6.2.1-dev/lib/cmake
  NO_DEFAULT_PATH
)
```

&rarr; try setting `QT_ADDITIONAL_PACKAGES_PREFIX_PATH` with `qtdeclarative-6.2.1-dev/lib/cmake`
&rarr; works : )
