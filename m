From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Sat, 14 May 2022 10:40:40 +0000
Message-ID: <169296.c1126688865@nixpkgs.nixlore.dev>
In-Reply-To: <169296@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#issuecomment-1126688865
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2 more to fix ; )

https://github.com/qt/qtwebengine/blob/dev/src/core/doc/src/qtwebengine-deploying.qdoc
```
    Resources are searched from the following locations:

    \list
        \li On Linux and Windows: the \c resources directory in the directory
            specified by QLibraryInfo::location(QLibraryInfo::DataPath)
        \li On \macos: \c .app/Content/Resources
    \endlist

    \section2 Translations

    Locale data (such as \c en-US.pak) is searched form the following locations:

    \list
        \li On \macos: \c .app/Content/Resources
        \li On Linux and Windows: \c qtwebengine_locales directory in the
            directory specified by
            QLibraryInfo::location(QLibraryInfo::TranslationsPath)
    \endlist
```
https://doc.qt.io/qt-6/qlibraryinfo.html
https://doc.qt.io/qt-6/qt-conf.html

please try
```nix
{
  postInstall = ''
    cat >$out/bin/qt.conf <<EOF
    [Paths]
    ; we must set Prefix to set other paths
    Prefix = ${qtbase}
    Data = ${qtwebengine}
    Translations = ${qtwebengine}/translations
    EOF
  '';
```
ideally qt would support env's for all paths
the `qt.conf` is searched in `dirname(argv[0])`
