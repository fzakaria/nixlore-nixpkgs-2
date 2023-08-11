From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtbase: fix macdeployqt would not find qmlimportscanner
Date: Fri, 11 Aug 2023 02:00:27 +0000
Message-ID: <248149.rc1290828885@nixpkgs.nixlore.dev>
In-Reply-To: <248149.patch.a5b92645f1e6@nixpkgs.nixlore.dev>
References: <248149@nixpkgs.nixlore.dev> <248149.patch.a5b92645f1e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248149#discussion_r1290828885
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/patches/0010-qtbase-pass-to-qmlimportscanner-the-QML2_IMPORT_PATH.patch b/pkgs/development/libraries/qt-6/patches/0010-qtbase-pass-to-qmlimportscanner-the-QML2_IMPORT_PATH.patch
> @@ -0,0 +1,30 @@
> [...]
> +     }
> +
> ++    // In a modularized installation of qt as we have in Nix, instead, we will
> ++    // read the paths from the environment, as they are spread in multiple
> ++    // locations and normally set in the environment like this
> ++    auto envQmlImportPaths = ::qgetenv("QML2_IMPORT_PATH").split(':');
> ++    for (const QString &importPath : envQmlImportPaths)
> ++        argumentList << "-importPath" << importPath;

Can we upstream this part? Loading qml from `QML2_IMPORT_PATH` sounds like what it should already be doing.
