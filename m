From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] qtcreator: 5.0.3 -> 9.0.1
Date: Sun, 12 Feb 2023 16:06:37 +0000
Message-ID: <189504.c1427069057@nixpkgs.nixlore.dev>
In-Reply-To: <189504@nixpkgs.nixlore.dev>
References: <189504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189504#issuecomment-1427069057
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/milahu/nixpkgs/tree/qtcreator-9.0.1-devel

qtcreator 9.0.1 fails to detect qtdeclarative
```sh
nix-shell -p cmake gnumake gcc gdb qt6.{qtbase,qttools,qtdeclarative}{,.dev} 
qml --version 2>/dev/null 
# Qml Runtime 6.4.2
./result/bin/qtcreator
```
edit, preferences, kits, qt versions, qt 6

> No QML utility installed
```sh
strace -f -e trace=file,process ./result/bin/qtcreator 2>qtcreator-trace.txt
```
```
cat qtcreator-trace.txt | grep -w qml | grep -v -e qml-type -e '\.qml'

access("/nix/store/sl7p64njkch2bgnhza246idn26jrvyv1-qtbase-6.4.2/bin/qml", X_OK) = -1 ENOENT (No such file or directory)
```
```
cat qtcreator-trace.txt | grep execve | grep qtbase-6.4.2-dev/bin/qmake

execve("/nix/store/5xcixfkkcqlrvwcislwywam9il0jls4i-qtbase-6.4.2-dev/bin/qmake", ["/nix/store/5xcixfkkcqlrvwcislwyw"..., "-query"], 0x1908250 /* 189 vars */ <unfinished ...>
```
`qmake -query` is used to find `qml` in `QT_INSTALL_BINS`
```
qmake -query

QT_SYSROOT:
QT_INSTALL_PREFIX:/nix/store/sl7p64njkch2bgnhza246idn26jrvyv1-qtbase-6.4.2
QT_INSTALL_ARCHDATA:/nix/store/sl7p64njkch2bgnhza246idn26jrvyv1-qtbase-6.4.2
QT_INSTALL_DATA:/nix/store/sl7p64njkch2bgnhza246idn26jrvyv1-qtbase-6.4.2
QT_INSTALL_DOCS:/nix/store/sl7p64njkch2bgnhza246idn26jrvyv1-qtbase-6.4.2/doc
QT_INSTALL_HEADERS:/nix/store/sl7p64njkch2bgnhza246idn26jrvyv1-qtbase-6.4.2/include
QT_INSTALL_LIBS:/nix/store/sl7p64njkch2bgnhza246idn26jrvyv1-qtbase-6.4.2/lib
QT_INSTALL_LIBEXECS:/nix/store/sl7p64njkch2bgnhza246idn26jrvyv1-qtbase-6.4.2/libexec
QT_INSTALL_BINS:/nix/store/sl7p64njkch2bgnhza246idn26jrvyv1-qtbase-6.4.2/bin
QT_INSTALL_TESTS:/nix/store/sl7p64njkch2bgnhza246idn26jrvyv1-qtbase-6.4.2/tests
QT_INSTALL_PLUGINS:/nix/store/sl7p64njkch2bgnhza246idn26jrvyv1-qtbase-6.4.2/lib/qt-6/plugins
QT_INSTALL_QML:/nix/store/sl7p64njkch2bgnhza246idn26jrvyv1-qtbase-6.4.2/lib/qt-6/qml
QT_INSTALL_TRANSLATIONS:/nix/store/sl7p64njkch2bgnhza246idn26jrvyv1-qtbase-6.4.2/translations
QT_INSTALL_CONFIGURATION:
QT_INSTALL_EXAMPLES:/nix/store/sl7p64njkch2bgnhza246idn26jrvyv1-qtbase-6.4.2/examples
QT_INSTALL_DEMOS:/nix/store/sl7p64njkch2bgnhza246idn26jrvyv1-qtbase-6.4.2/examples
QT_HOST_PREFIX:/nix/store/sl7p64njkch2bgnhza246idn26jrvyv1-qtbase-6.4.2
QT_HOST_DATA:/nix/store/sl7p64njkch2bgnhza246idn26jrvyv1-qtbase-6.4.2
QT_HOST_BINS:/nix/store/sl7p64njkch2bgnhza246idn26jrvyv1-qtbase-6.4.2/bin
QT_HOST_LIBEXECS:/nix/store/sl7p64njkch2bgnhza246idn26jrvyv1-qtbase-6.4.2/libexec
QT_HOST_LIBS:/nix/store/sl7p64njkch2bgnhza246idn26jrvyv1-qtbase-6.4.2/lib
QMAKE_SPEC:linux-g++
QMAKE_XSPEC:linux-g++
QMAKE_VERSION:3.1
QT_VERSION:6.4.2
```
qtcreator-9.0.1/share/qtcreator/externaltools/qml.xml is not used
```
cat qtcreator-trace.txt | grep -w qml | grep -v -e qml-type -e '\.qml'

access("/nix/store/6kj9nzxmvph2w30vwmmnsjpg9p8p0ifc-qtcreator-9.0.1/share/qtcreator/externaltools/qml.xml", R_OK) = 0
access("/nix/store/sl7p64njkch2bgnhza246idn26jrvyv1-qtbase-6.4.2/bin/qml", X_OK) = -1 ENOENT (No such file or directory)
```
qml.xml is not used
```xml
<externaltool id="qml">
    <description>Runs the current QML file with QML utility.</description>
    <displayname>QML utility</displayname>
    <category>Qt Quick</category>
    <order>1</order>
    <executable>
        <path>%{CurrentDocument:Project:QT_INSTALL_BINS}/qml</path>
        <path>qml</path>
        <arguments>%{CurrentDocument:FilePath}</arguments>
        <workingdirectory>%{CurrentDocument:Path}</workingdirectory>
        <environment>QT_LOGGING_TO_CONSOLE%3D1</environment>
    </executable>
</externaltool>
```
fails because `QT_INSTALL_BINS=${qt6.qtbase.out}/bin`
and qml is installed in `${qt6.qtdeclarative.dev}/bin`

but patching `<path>` has no effect
so `qtcreator-9.0.1/share/qtcreator/externaltools/qml.xml` is \*not\* used to find qml

qtcreator calls
```
qmake -query

QT_SYSROOT:
QT_INSTALL_PREFIX:/nix/store/j6vrr7vb8gfnv9klxx22ir5fzwwj3hk6-qtbase-6.4.2
QT_INSTALL_ARCHDATA:/nix/store/j6vrr7vb8gfnv9klxx22ir5fzwwj3hk6-qtbase-6.4.2
QT_INSTALL_DATA:/nix/store/j6vrr7vb8gfnv9klxx22ir5fzwwj3hk6-qtbase-6.4.2
QT_INSTALL_DOCS:/nix/store/j6vrr7vb8gfnv9klxx22ir5fzwwj3hk6-qtbase-6.4.2/doc
QT_INSTALL_HEADERS:/nix/store/j6vrr7vb8gfnv9klxx22ir5fzwwj3hk6-qtbase-6.4.2/include
QT_INSTALL_LIBS:/nix/store/j6vrr7vb8gfnv9klxx22ir5fzwwj3hk6-qtbase-6.4.2/lib
QT_INSTALL_LIBEXECS:/nix/store/j6vrr7vb8gfnv9klxx22ir5fzwwj3hk6-qtbase-6.4.2/libexec
QT_INSTALL_BINS:/nix/store/j6vrr7vb8gfnv9klxx22ir5fzwwj3hk6-qtbase-6.4.2/bin
QT_INSTALL_TESTS:/nix/store/j6vrr7vb8gfnv9klxx22ir5fzwwj3hk6-qtbase-6.4.2/tests
QT_INSTALL_PLUGINS:/nix/store/j6vrr7vb8gfnv9klxx22ir5fzwwj3hk6-qtbase-6.4.2/lib/qt-6/plugins
QT_INSTALL_QML:/nix/store/j6vrr7vb8gfnv9klxx22ir5fzwwj3hk6-qtbase-6.4.2/lib/qt-6/qml
QT_INSTALL_TRANSLATIONS:/nix/store/j6vrr7vb8gfnv9klxx22ir5fzwwj3hk6-qtbase-6.4.2/translations
QT_INSTALL_CONFIGURATION:
QT_INSTALL_EXAMPLES:/nix/store/j6vrr7vb8gfnv9klxx22ir5fzwwj3hk6-qtbase-6.4.2/examples
QT_INSTALL_DEMOS:/nix/store/j6vrr7vb8gfnv9klxx22ir5fzwwj3hk6-qtbase-6.4.2/examples
QT_HOST_PREFIX:/nix/store/j6vrr7vb8gfnv9klxx22ir5fzwwj3hk6-qtbase-6.4.2
QT_HOST_DATA:/nix/store/j6vrr7vb8gfnv9klxx22ir5fzwwj3hk6-qtbase-6.4.2
QT_HOST_BINS:/nix/store/j6vrr7vb8gfnv9klxx22ir5fzwwj3hk6-qtbase-6.4.2/bin
QT_HOST_LIBEXECS:/nix/store/j6vrr7vb8gfnv9klxx22ir5fzwwj3hk6-qtbase-6.4.2/libexec
QT_HOST_LIBS:/nix/store/j6vrr7vb8gfnv9klxx22ir5fzwwj3hk6-qtbase-6.4.2/lib
QMAKE_SPEC:linux-g++
QMAKE_XSPEC:linux-g++
QMAKE_VERSION:3.1
QT_VERSION:6.4.2
```
and uses

> QT_INSTALL_BINS:/nix/store/j6vrr7vb8gfnv9klxx22ir5fzwwj3hk6-qtbase-6.4.2/bin

to find qml
