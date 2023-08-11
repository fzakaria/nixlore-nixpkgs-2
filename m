From: "arximboldi" <arximboldi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtbase: fix macdeployqt would not find qmlimportscanner
Date: Fri, 11 Aug 2023 09:14:06 +0000
Message-ID: <248149.rc1291098838@nixpkgs.nixlore.dev>
In-Reply-To: <248149.rc1290828248@nixpkgs.nixlore.dev>
References: <248149@nixpkgs.nixlore.dev> <248149.rc1290828248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248149#discussion_r1291098838
X-GitHub-Login: arximboldi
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

I left the old logic there behind the check in case there are scenarios (present or future) I haven't considered in which this is needed or useful. I think it doesn't hurt and it may save us from inadvertently breaking things.
