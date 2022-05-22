From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Sun, 22 May 2022 13:27:28 +0000
Message-ID: <169296.c1133896656@nixpkgs.nixlore.dev>
In-Reply-To: <169296@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#issuecomment-1133896656
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> upstream seems to have no interest to support having qt components installed in multiple prefixes.

could be as simple as

```cc
// qtbase/src/corelib/global/qlibraryinfo.cpp

static QSettings *findConfiguration()
{
    if (QLibraryInfoPrivate::qtconfManualPath)
        return new QSettings(*QLibraryInfoPrivate::qtconfManualPath, QSettings::IniFormat);

    // new code
    // use qt.conf from env
    QString qtconfigEnv = qgetenv("QT_CONF");    
    if (!qtconfigEnv.isEmpty() && QFile::exists(qtconfigEnv)) {
        return new QSettings(qtconfigEnv, QSettings::IniFormat);
    }

    QString qtconfig = QStringLiteral(":/qt/etc/qt.conf");
```

via `cd qtbase && grep -r -F '"qt.conf"'`

related

- [Qt.conf defined in envionment variable QTBUG-1132](https://bugreports.qt.io/browse/QTBUG-1132)
- [allow the location of qt.conf to be specified at runtime QTBUG-58637](https://bugreports.qt.io/browse/QTBUG-58637)
- [set qmake config via environment variables QTBUG-98724](https://bugreports.qt.io/browse/QTBUG-98724)
