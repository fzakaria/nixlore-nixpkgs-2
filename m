From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fcitx5-chinese-addons fails to build
Date: Sat, 03 Apr 2021 06:27:03 +0000
Message-ID: <118382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118382
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

As shown in the title, the issue happens on a x86_64 NixOS unstable system.

// Seems like `qtdeclarative` should be upgraded to 5.15.3 to solve this issue I guess?

**To Reproduce**
[My NixOS configuration files here.](https://github.com/bobby285271/nixos-config/blob/819d341744884bc2a2c3d54d8f63d2073a0a8f02/sys/i18n.nix#L4-L11)

```
i18n = {
  inputMethod = {
    enabled = "fcitx5";
    fcitx5.addons = [ pkgs.fcitx5-chinese-addons ];
  };
};
```

The output of `nixos-rebuild switch --upgrade`:

```
unpacking channels...
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/xazm3g7g3yivv1r4yn98kydxp1aq27nm-fcitx5-chinese-addons-5.0.3.drv
  /nix/store/4362xbjhjwk471n1n8j65j9lgd90vl1g-fcitx5-with-addons-5.0.4.drv
  /nix/store/cdyj52s49i4khzavxq7ahcb9p9dfczas-gtk2-immodule.cache.drv
  /nix/store/kazf6jmdwd2pn3p607063vlwrnjhasp5-gtk3-immodule.cache.drv
  /nix/store/cq9h3zrbw9zxnzn8lv7hjnfzmvbs11x2-system-path.drv
  /nix/store/8lm5xfkbbi7p7hh4wxryr15n5h1k93w1-dbus-1.drv
  /nix/store/0g5bf0h6wb19j4smnaandlfz8d5jsipc-unit-dbus.service.drv
  /nix/store/3r0p24rnzsw01nbmr05v32a0lz1mklag-unit-systemd-fsck-.service.drv
  /nix/store/midr6lxz0qkyjzfaxmz9wyc3rv5d35f8-unit-accounts-daemon.service.drv
  /nix/store/p207b1nx9dbahfmqi7p39bzxlx64qkbm-unit-polkit.service.drv
  /nix/store/m94x322igfdjf33v2apsnx71sfmzb6g6-system-units.drv
  /nix/store/9id2rs0wh50mrxfw5dd78z69p3pfpp12-unit-dbus.service.drv
  /nix/store/pslhilm0q88kplg7cqnr3p0qlhmbafib-user-units.drv
  /nix/store/7yl9nm69cygswwv08zj6a5ymi06p5baf-etc.drv
  /nix/store/ylm2b8hslap90ad4xqzbqql24xxl6zn8-nixos-system-inspiron-21.05pre279456.04a2b269d89.drv
building '/nix/store/xazm3g7g3yivv1r4yn98kydxp1aq27nm-fcitx5-chinese-addons-5.0.3.drv'...
qtPreHook
unpacking sources
unpacking source archive /nix/store/wzfsnl4mzcrgy74jlsl4nghyvvkf7f2i-source
source root is source
patching sources
configuring
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/pvhjf73da745qd0jbgqqkc74s792nxsl-fcitx5-chinese-addons-5.0.3/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/pvhjf73da745qd0jbgqqkc74s792nxsl-fcitx5-chinese-addons-5.0.3/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/pvhjf73da745qd0jbgqqkc74s792nxsl-fcitx5-chinese-addons-5.0.3/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/pvhjf73da745qd0jbgqqkc74s792nxsl-fcitx5-chinese-addons-5.0.3/share/doc/fcitx5-chinese-addons -DCMAKE_INSTALL_INFODIR=/nix/store/pvhjf73da745qd0jbgqqkc74s792nxsl-fcitx5-chinese-addons-5.0.3/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/pvhjf73da745qd0jbgqqkc74s792nxsl-fcitx5-chinese-addons-5.0.3/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/pvhjf73da745qd0jbgqqkc74s792nxsl-fcitx5-chinese-addons-5.0.3/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/pvhjf73da745qd0jbgqqkc74s792nxsl-fcitx5-chinese-addons-5.0.3/include -DCMAKE_INSTALL_SBINDIR=/nix/store/pvhjf73da745qd0jbgqqkc74s792nxsl-fcitx5-chinese-addons-5.0.3/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/pvhjf73da745qd0jbgqqkc74s792nxsl-fcitx5-chinese-addons-5.0.3/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/pvhjf73da745qd0jbgqqkc74s792nxsl-fcitx5-chinese-addons-5.0.3/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/xdii8qvch5h8chyp0z2is2qzky565w68-binutils-2.35.1/bin/strip -DCMAKE_RANLIB=/nix/store/xdii8qvch5h8chyp0z2is2qzky565w68-binutils-2.35.1/bin/ranlib -DCMAKE_AR=/nix/store/xdii8qvch5h8chyp0z2is2qzky565w68-binutils-2.35.1/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/pvhjf73da745qd0jbgqqkc74s792nxsl-fcitx5-chinese-addons-5.0.3 -DUSE_WEBKIT=off -DKDE_INSTALL_EXECROOTDIR=/nix/store/pvhjf73da745qd0jbgqqkc74s792nxsl-fcitx5-chinese-addons-5.0.3 -DKDE_INSTALL_BINDIR=/nix/store/pvhjf73da745qd0jbgqqkc74s792nxsl-fcitx5-chinese-addons-5.0.3/bin -DKDE_INSTALL_SBINDIR=/nix/store/pvhjf73da745qd0jbgqqkc74s792nxsl-fcitx5-chinese-addons-5.0.3/sbin -DKDE_INSTALL_LIBDIR=/nix/store/pvhjf73da745qd0jbgqqkc74s792nxsl-fcitx5-chinese-addons-5.0.3/lib -DKDE_INSTALL_LIBEXECDIR=/nix/store/pvhjf73da745qd0jbgqqkc74s792nxsl-fcitx5-chinese-addons-5.0.3/libexec -DKDE_INSTALL_CMAKEPACKAGEDIR=/nix/store/pvhjf73da745qd0jbgqqkc74s792nxsl-fcitx5-chinese-addons-5.0.3/lib/cmake -DKDE_INSTALL_INCLUDEDIR=/nix/store/pvhjf73da745qd0jbgqqkc74s792nxsl-fcitx5-chinese-addons-5.0.3/include -DKDE_INSTALL_LOCALSTATEDIR=/var -DKDE_INSTALL_DATAROOTDIR=/nix/store/pvhjf73da745qd0jbgqqkc74s792nxsl-fcitx5-chinese-addons-5.0.3/share -DKDE_INSTALL_DATADIR=/nix/store/pvhjf73da745qd0jbgqqkc74s792nxsl-fcitx5-chinese-addons-5.0.3/share -DKDE_INSTALL_DOCBUNDLEDIR=/nix/store/pvhjf73da745qd0jbgqqkc74s792nxsl-fcitx5-chinese-addons-5.0.3/share/doc/HTML -DKDE_INSTALL_KCFGDIR=/nix/store/pvhjf73da745qd0jbgqqkc74s792nxsl-fcitx5-chinese-addons-5.0.3/share/config.kcfg -DKDE_INSTALL_KCONFUPDATEDIR=/nix/store/pvhjf73da745qd0jbgqqkc74s792nxsl-fcitx5-chinese-addons-5.0.3/share/kconf_update -DKDE_INSTALL_KSERVICES5DIR=/nix/store/pvhjf73da745qd0jbgqqkc74s792nxsl-fcitx5-chinese-addons-5.0.3/share/kservices5 -DKDE_INSTALL_KSERVICETYPES5DIR=/nix/store/pvhjf73da745qd0jbgqqkc74s792nxsl-fcitx5-chinese-addons-5.0.3/share/kservicetypes5 -DKDE_INSTALL_KXMLGUI5DIR=/nix/store/pvhjf73da745qd0jbgqqkc74s792nxsl-fcitx5-chinese-addons-5.0.3/share/kxmlgui5 -DKDE_INSTALL_KNOTIFY5RCDIR=/nix/store/pvhjf73da745qd0jbgqqkc74s792nxsl-fcitx5-chinese-addons-5.0.3/share/knotifications5 -DKDE_INSTALL_ICONDIR=/nix/store/pvhjf73da745qd0jbgqqkc74s792nxsl-fcitx5-chinese-addons-5.0.3/share/icons -DKDE_INSTALL_LOCALEDIR=/nix/store/pvhjf73da745qd0jbgqqkc74s792nxsl-fcitx5-chinese-addons-5.0.3/share/locale -DKDE_INSTALL_SOUNDDIR=/nix/store/pvhjf73da745qd0jbgqqkc74s792nxsl-fcitx5-chinese-addons-5.0.3/share/sounds -DKDE_INSTALL_TEMPLATEDIR=/nix/store/pvhjf73da745qd0jbgqqkc74s792nxsl-fcitx5-chinese-addons-5.0.3/share/templates -DKDE_INSTALL_WALLPAPERDIR=/nix/store/pvhjf73da745qd0jbgqqkc74s792nxsl-fcitx5-chinese-addons-5.0.3/share/wallpapers -DKDE_INSTALL_APPDIR=/nix/store/pvhjf73da745qd0jbgqqkc74s792nxsl-fcitx5-chinese-addons-5.0.3/share/applications -DKDE_INSTALL_DESKTOPDIR=/nix/store/pvhjf73da745qd0jbgqqkc74s792nxsl-fcitx5-chinese-addons-5.0.3/share/desktop-directories -DKDE_INSTALL_MIMEDIR=/nix/store/pvhjf73da745qd0jbgqqkc74s792nxsl-fcitx5-chinese-addons-5.0.3/share/mime/packages -DKDE_INSTALL_METAINFODIR=/nix/store/pvhjf73da745qd0jbgqqkc74s792nxsl-fcitx5-chinese-addons-5.0.3/share/appdata -DKDE_INSTALL_MANDIR=/nix/store/pvhjf73da745qd0jbgqqkc74s792nxsl-fcitx5-chinese-addons-5.0.3/share/man -DKDE_INSTALL_INFODIR=/nix/store/pvhjf73da745qd0jbgqqkc74s792nxsl-fcitx5-chinese-addons-5.0.3/share/info -DKDE_INSTALL_DBUSDIR=/nix/store/pvhjf73da745qd0jbgqqkc74s792nxsl-fcitx5-chinese-addons-5.0.3/share/dbus-1 -DKDE_INSTALL_DBUSINTERFACEDIR=/nix/store/pvhjf73da745qd0jbgqqkc74s792nxsl-fcitx5-chinese-addons-5.0.3/share/dbus-1/interfaces -DKDE_INSTALL_DBUSSERVICEDIR=/nix/store/pvhjf73da745qd0jbgqqkc74s792nxsl-fcitx5-chinese-addons-5.0.3/share/dbus-1/services -DKDE_INSTALL_DBUSSYSTEMSERVICEDIR=/nix/store/pvhjf73da745qd0jbgqqkc74s792nxsl-fcitx5-chinese-addons-5.0.3/share/dbus-1/system-services -DKDE_INSTALL_SYSCONFDIR=/nix/store/pvhjf73da745qd0jbgqqkc74s792nxsl-fcitx5-chinese-addons-5.0.3/etc -DKDE_INSTALL_CONFDIR=/nix/store/pvhjf73da745qd0jbgqqkc74s792nxsl-fcitx5-chinese-addons-5.0.3/etc/xdg -DKDE_INSTALL_AUTOSTARTDIR=/nix/store/pvhjf73da745qd0jbgqqkc74s792nxsl-fcitx5-chinese-addons-5.0.3/etc/xdg/autostart -DKDE_INSTALL_QTPLUGINDIR=/nix/store/pvhjf73da745qd0jbgqqkc74s792nxsl-fcitx5-chinese-addons-5.0.3/lib/qt-5.15.2/plugins -DKDE_INSTALL_PLUGINDIR=/nix/store/pvhjf73da745qd0jbgqqkc74s792nxsl-fcitx5-chinese-addons-5.0.3/lib/qt-5.15.2/plugins -DKDE_INSTALL_QMLDIR=/nix/store/pvhjf73da745qd0jbgqqkc74s792nxsl-fcitx5-chinese-addons-5.0.3/lib/qt-5.15.2/qml 
-- The C compiler identification is GNU 10.2.0
-- The CXX compiler identification is GNU 10.2.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/pqiwg1jw0s7qzdi4m9xbps2jb98fsxbx-gcc-wrapper-10.2.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/pqiwg1jw0s7qzdi4m9xbps2jb98fsxbx-gcc-wrapper-10.2.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Looking for dgettext
-- Looking for dgettext - found
-- Found LibIntl: /nix/store/pclcc5kl1bkkns8410f6l0dhrnmxll7x-glibc-2.32-37-dev/include  
-- Looking for pthread_create
-- Looking for pthread_create - not found
-- Found Pthread: /nix/store/pclcc5kl1bkkns8410f6l0dhrnmxll7x-glibc-2.32-37-dev/include  
-- Found PkgConfig: pkg-config (found version "0.29.2") 
-- Found Gettext: /nix/store/4w5immj9jfwzajr1lzwxsa09ydgri8vg-gettext-0.21/bin/msgmerge (found version "0.21") 
-- Checking for module 'libcurl'
--   Found libcurl, version 7.74.0
-- Found OpenCC: /nix/store/3lhnmhzxsy5z5s8f8bp88y9r3q1qd28v-opencc-1.0.6/lib/libopencc.so (found version "1.0.6") 
CMake Error at /nix/store/bfv70pjhrmpbxmavm7x20wzrdari48mw-qtwebengine-5.15.3-a059e74-dev/lib/cmake/Qt5WebEngineCore/Qt5WebEngineCoreConfig.cmake:97 (find_package):
  Could not find a configuration file for package "Qt5Quick" that is
  compatible with requested version "5.15.3".

  The following configuration files were considered but not accepted:

    /nix/store/lg0gwblna9njvb8alv8rhljqm52q85z0-qtdeclarative-5.15.2-dev/lib/cmake/Qt5Quick/Qt5QuickConfig.cmake, version: 5.15.2

Call Stack (most recent call first):
  /nix/store/bfv70pjhrmpbxmavm7x20wzrdari48mw-qtwebengine-5.15.3-a059e74-dev/lib/cmake/Qt5WebEngineWidgets/Qt5WebEngineWidgetsConfig.cmake:97 (find_package)
  CMakeLists.txt:53 (find_package)


-- Configuring incomplete, errors occurred!
See also "/build/source/build/CMakeFiles/CMakeOutput.log".
See also "/build/source/build/CMakeFiles/CMakeError.log".
builder for '/nix/store/xazm3g7g3yivv1r4yn98kydxp1aq27nm-fcitx5-chinese-addons-5.0.3.drv' failed with exit code 1
cannot build derivation '/nix/store/4362xbjhjwk471n1n8j65j9lgd90vl1g-fcitx5-with-addons-5.0.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/cq9h3zrbw9zxnzn8lv7hjnfzmvbs11x2-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ylm2b8hslap90ad4xqzbqql24xxl6zn8-nixos-system-inspiron-21.05pre279456.04a2b269d89.drv': 1 dependencies couldn't be built
error: build of '/nix/store/ylm2b8hslap90ad4xqzbqql24xxl6zn8-nixos-system-inspiron-21.05pre279456.04a2b269d89.drv' failed

```

**Metadata**

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.107, NixOS, 21.05pre279012.ad47284f8b0 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-21.05pre279456.04a2b269d89"`
 - channels(bobby285271): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118382
