From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtbase: add patch: use qt.conf from NIXOS_QT_CONF
Date: Fri, 27 May 2022 01:25:00 +0000
Message-ID: <174306.c1139194489@nixpkgs.nixlore.dev>
In-Reply-To: <174306@nixpkgs.nixlore.dev>
References: <174306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174306#issuecomment-1139194489
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

currently broken with recursive_init_error

```
$ NIXOS_QT_CONF_DEBUG=1 NIXOS_QT_CONF=./qt.conf ./result/bin/hello-qt6 
hello
NIXOS_QT_CONF_DEBUG: loading qt.conf from ./qt.conf
NIXOS_QT_CONF_DEBUG: loaded qt.conf -> paths:
terminate called after throwing an instance of '__gnu_cxx::recursive_init_error'
  what():  std::exception
Aborted (core dumped)
```

should look like

```
$ NIXOS_QT_CONF_DEBUG=1 NIXOS_QT_CONF=./qt.conf ./result/bin/hello-qt6 
hello
NIXOS_QT_CONF_DEBUG: loading qt.conf from ./qt.conf
NIXOS_QT_CONF_DEBUG: loaded qt.conf -> paths:
NIXOS_QT_CONF_DEBUG: PrefixPath             = /nix/store/lh82jg2k91sy8qnqcxnw4xf2wgs8ijd9-qtbase-6.3.0
NIXOS_QT_CONF_DEBUG: DocumentationPath      = /nix/store/lh82jg2k91sy8qnqcxnw4xf2wgs8ijd9-qtbase-6.3.0/doc
NIXOS_QT_CONF_DEBUG: HeadersPath            = /nix/store/lh82jg2k91sy8qnqcxnw4xf2wgs8ijd9-qtbase-6.3.0/include
NIXOS_QT_CONF_DEBUG: LibrariesPath          = /nix/store/lh82jg2k91sy8qnqcxnw4xf2wgs8ijd9-qtbase-6.3.0/lib
NIXOS_QT_CONF_DEBUG: LibraryExecutablesPath = /nix/store/lh82jg2k91sy8qnqcxnw4xf2wgs8ijd9-qtbase-6.3.0/libexec
NIXOS_QT_CONF_DEBUG: BinariesPath           = /nix/store/lh82jg2k91sy8qnqcxnw4xf2wgs8ijd9-qtbase-6.3.0/bin
NIXOS_QT_CONF_DEBUG: PluginsPath            = /nix/store/lh82jg2k91sy8qnqcxnw4xf2wgs8ijd9-qtbase-6.3.0/lib/qt-6/plugins
NIXOS_QT_CONF_DEBUG: QmlImportsPath         = /nix/store/lh82jg2k91sy8qnqcxnw4xf2wgs8ijd9-qtbase-6.3.0/lib/qt-6/qml
NIXOS_QT_CONF_DEBUG: ArchDataPath           = /nix/store/lh82jg2k91sy8qnqcxnw4xf2wgs8ijd9-qtbase-6.3.0
NIXOS_QT_CONF_DEBUG: DataPath               = /nix/store/lh82jg2k91sy8qnqcxnw4xf2wgs8ijd9-qtbase-6.3.0
NIXOS_QT_CONF_DEBUG: TranslationsPath       = /nix/store/lh82jg2k91sy8qnqcxnw4xf2wgs8ijd9-qtbase-6.3.0/translations
NIXOS_QT_CONF_DEBUG: ExamplesPath           = /nix/store/lh82jg2k91sy8qnqcxnw4xf2wgs8ijd9-qtbase-6.3.0/examples
NIXOS_QT_CONF_DEBUG: TestsPath              = /nix/store/lh82jg2k91sy8qnqcxnw4xf2wgs8ijd9-qtbase-6.3.0/tests
NIXOS_QT_CONF_DEBUG: SettingsPath           = /nix/store/lh82jg2k91sy8qnqcxnw4xf2wgs8ijd9-qtbase-6.3.0/etc/xdg
```

printing the paths would be nice for debugging, but not really necessary
