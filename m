From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] QGIS 3.28 -> QGIS 3.32.2
Date: Tue, 22 Aug 2023 09:10:20 +0000
Message-ID: <250571.rc1301312949@nixpkgs.nixlore.dev>
In-Reply-To: <250571.patch.c474ee706b1d@nixpkgs.nixlore.dev>
References: <250571@nixpkgs.nixlore.dev> <250571.patch.c474ee706b1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250571#discussion_r1301312949
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/unwrapped.nix b/pkgs/applications/gis/qgis/unwrapped.nix
> @@ -120,36 +120,50 @@ in mkDerivation rec {
> [...]
>        pyQt5PackageDir = "${py.pkgs.pyqt5}/${py.pkgs.python.sitePackages}";
>        qsciPackageDir = "${py.pkgs.qscintilla-qt5}/${py.pkgs.python.sitePackages}";
>      })
> +    ./fix-qsci.patch
>    ];
>  
> +  #QT_QPA_PLATFORM_PLUGIN_PATH="${qt5.qtbase.bin}/lib/qt-${qt5.qtbase.version}/plugins/platforms";
> +  QT_QPA_PLATFORM_PLUGIN_PATH="/nix/store/9j0acz9qqp1lygwif5jncpz8hsyfmylw-qtbase-5.15.9-bin/lib/qt-5.15.9/plugins/platforms";

You can't hardcode path like this. The has will change when qtbase dependency or qtbase itself will change. You can use `${qtbase.bin}/lib/qt-${qtbase.version}/plugins/platforms` instead.
