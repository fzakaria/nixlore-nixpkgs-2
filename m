From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] [WIP] Qt 5.15 static build, help needed
Date: Sun, 05 Dec 2021 04:58:24 +0000
Message-ID: <136107.rc762510847@nixpkgs.nixlore.dev>
In-Reply-To: <136107.patch.5878ee7ef67e@nixpkgs.nixlore.dev>
References: <136107@nixpkgs.nixlore.dev> <136107.patch.5878ee7ef67e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136107#discussion_r762510847
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
> @@ -113,6 +135,22 @@ stdenv.mkDerivation {
> [...]
> +    substituteInPlace .qmake.conf \
> +      --replace 'CONFIG += warning_clean' \
> +                'CONFIG += warning_clean c++11'
> +
> +    sed -iE 's!^QMAKE_CXXFLAGS.*!QMAKE_CXXFLAGS += ${clangCxxFlags}!g'\
> +      mkspecs/linux-clang-libc++/qmake.conf
> +    sed -iE 's!^QMAKE_LFLAGS.*!QMAKE_LFLAGS += ${clangCxxLdflags}!g'\
> +      mkspecs/linux-clang-libc++/qmake.conf

```suggestion
    sed -iE -e 's!^QMAKE_CXXFLAGS.*!QMAKE_CXXFLAGS += ${clangCxxFlags}!g' \
    -e 's!^QMAKE_LFLAGS.*!QMAKE_LFLAGS += ${clangCxxLdflags}!g' \
      mkspecs/linux-clang-libc++/qmake.conf
```

FYI this could be done like this but does not matter.
