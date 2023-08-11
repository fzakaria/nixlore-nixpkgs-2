From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtbase: fix macdeployqt would not find qmlimportscanner
Date: Fri, 11 Aug 2023 01:58:37 +0000
Message-ID: <248149.rc1290828248@nixpkgs.nixlore.dev>
In-Reply-To: <248149.patch.a5b92645f1e6@nixpkgs.nixlore.dev>
References: <248149@nixpkgs.nixlore.dev> <248149.patch.a5b92645f1e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248149#discussion_r1290828248
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/patches/0009-qtbase-check-in-the-QML-folder-of-this-library-does-actuall.patch b/pkgs/development/libraries/qt-6/patches/0009-qtbase-check-in-the-QML-folder-of-this-library-does-actuall.patch
> @@ -0,0 +1,35 @@
> [...]
> ++
> +     QString qmlImportsPath = QLibraryInfo::path(QLibraryInfo::QmlImportsPath);
> +-    argumentList.append( "-importPath");
> +-    argumentList.append(qmlImportsPath);
> ++    if (QFile::exists(qmlImportsPath)) {
> ++        argumentList.append( "-importPath");
> ++        argumentList.append(qmlImportsPath);
> ++    }

If I read the commit message correctly, this path should never exist? We don't even have to check. (An if the "complain" is just a warning I thinking leaving it is fine)
