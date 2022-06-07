From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtbase: add patch: use qt.conf from NIXOS_QT_CONF
Date: Tue, 07 Jun 2022 15:41:13 +0000
Message-ID: <174306.c1148842345@nixpkgs.nixlore.dev>
In-Reply-To: <174306@nixpkgs.nixlore.dev>
References: <174306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174306#issuecomment-1148842345
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this doesn't seem to help qmake find the proper location of spec files

the error `Could not find qmake spec 'linux-g++'` is fixed by setting `HostData`
```nix
buildPythonPackage {
  NIXOS_QT_CONF = "/tmp/qt.conf";
  #NIXOS_QT_CONF_DEBUG = "1";
  # preConfigure is too late:
  # NIXOS_QT_CONF_DEBUG: not found qt.conf in /tmp/qt.conf -> ignoring
  postUnpack = ''
    cat >/tmp/qt.conf <<EOF
    [Paths]
    Prefix = ${qtbase}
    Binaries = ${qtbase.dev}/bin
    ;Libraries = ${qtbase}/lib
    LibraryExecutables = ${qtbase.dev}/libexec
    Headers = ${qtbase.dev}/include
    QmlImports = ${qtdeclarative}/lib/qt-6/qml   
    Data = ${qtbase.dev}
    ArchData = ${qtbase.dev}
    Settings = ${qtbase.dev} ; ?
    Documentation = /var/empty
    Demos = /var/empty
    Examples = /var/empty
    Tests = /var/empty
    Plugins = /var/empty ; TODO some qt components have plugins
    Translations = /var/empty

    HostPrefix = ${qtbase}
    HostData = ${qtbase.dev}
    HostBinaries = ${qtbase.dev}/bin
    ;HostLibraries = ${qtbase}/lib
    HostLibraryExecutables = ${qtbase.dev}/libexec
    EOF

    # debug
    qmake -query -qtconf /tmp/qt.conf # -qtconf has the same effect as NIXOS_QT_CONF
    qmake -query
  '';
```
qmake -query
```
QT_SYSROOT:
QT_INSTALL_PREFIX:/nix/store/ll3lbpzms8r7m55dn7x21cd4h930wphp-qtbase-6.3.0
QT_INSTALL_ARCHDATA:/nix/store/h4pikgxyl3k7jr7zhj2vmz78xgnw988a-qtbase-6.3.0-dev
QT_INSTALL_DATA:/nix/store/h4pikgxyl3k7jr7zhj2vmz78xgnw988a-qtbase-6.3.0-dev
QT_INSTALL_DOCS:/var/empty
QT_INSTALL_HEADERS:/nix/store/h4pikgxyl3k7jr7zhj2vmz78xgnw988a-qtbase-6.3.0-dev/include
QT_INSTALL_LIBS:/nix/store/ll3lbpzms8r7m55dn7x21cd4h930wphp-qtbase-6.3.0/lib
QT_INSTALL_LIBEXECS:/nix/store/h4pikgxyl3k7jr7zhj2vmz78xgnw988a-qtbase-6.3.0-dev/libexec
QT_INSTALL_BINS:/nix/store/h4pikgxyl3k7jr7zhj2vmz78xgnw988a-qtbase-6.3.0-dev/bin
QT_INSTALL_TESTS:/var/empty
QT_INSTALL_PLUGINS:/var/empty
QT_INSTALL_QML:/var/empty
QT_INSTALL_TRANSLATIONS:/var/empty
QT_INSTALL_CONFIGURATION:
QT_INSTALL_EXAMPLES:/var/empty
QT_INSTALL_DEMOS:/var/empty
QT_HOST_PREFIX:/nix/store/ll3lbpzms8r7m55dn7x21cd4h930wphp-qtbase-6.3.0
QT_HOST_DATA:/nix/store/h4pikgxyl3k7jr7zhj2vmz78xgnw988a-qtbase-6.3.0-dev
QT_HOST_BINS:/nix/store/h4pikgxyl3k7jr7zhj2vmz78xgnw988a-qtbase-6.3.0-dev/bin
QT_HOST_LIBEXECS:/nix/store/h4pikgxyl3k7jr7zhj2vmz78xgnw988a-qtbase-6.3.0-dev/libexec
QT_HOST_LIBS:/nix/store/ll3lbpzms8r7m55dn7x21cd4h930wphp-qtbase-6.3.0/lib
QMAKE_SPEC:linux-g++
QMAKE_XSPEC:linux-g++
QMAKE_VERSION:3.1
QT_VERSION:6.3.0
```
problem is, when i do this in `postUnpack`
```nix
buildPythonPackage {
  postUnpack = ''
    export NIXOS_QT_CONF=/tmp/qt.conf
    export NIXOS_QT_CONF_DEBUG=1
    cat >/tmp/qt.conf <<EOF
    ...
    EOF
  '';
}
```
... then the env var is missing in python's `os.environ["NIXOS_QT_CONF"]`
