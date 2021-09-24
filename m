From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] KDE-frameworks: 5.85 -> 5.86
Date: Fri, 24 Sep 2021 18:49:28 +0000
Message-ID: <137669.c926849319@nixpkgs.nixlore.dev>
In-Reply-To: <137669@nixpkgs.nixlore.dev>
References: <137669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137669#issuecomment-926849319
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix in `purpose` for:
```
CMake Error at /nix/store/mkmcw4r01aqlyah1rb4fgk87i0hm7vw7-kaccounts-integration-21.08.0/lib/cmake/KAccounts/KAccountsMacros.cmake:29 (message):
  Could not find required intltool-merge executable.
Call Stack (most recent call first):
  src/plugins/youtube/CMakeLists.txt:4 (kaccounts_add_service)
```
and…
```
CMake Warning at /nix/store/v0yinqwvnycdjl23ch1qkas9ifzjwl64-cmake-3.21.2/share/cmake-3.21/Modules/CMakeFindDependencyMacro.cmake:47 (find_package):
  By not providing "FindAccountsQt5.cmake" in CMAKE_MODULE_PATH this project
  has asked CMake to find a package configuration file provided by
  "AccountsQt5", but CMake did not find one.

  Could not find a package configuration file provided by "AccountsQt5"
  (requested version 1.13) with any of the following names:

    AccountsQt5Config.cmake
    accountsqt5-config.cmake

  Add the installation prefix of "AccountsQt5" to CMAKE_PREFIX_PATH or set
  "AccountsQt5_DIR" to a directory containing one of the above files.  If
  "AccountsQt5" provides a separate development package or SDK, be sure it
  has been installed.
Call Stack (most recent call first):
  /nix/store/mkmcw4r01aqlyah1rb4fgk87i0hm7vw7-kaccounts-integration-21.08.0/lib/cmake/KAccounts/KAccountsConfig.cmake:31 (find_dependency)
  CMakeLists.txt:33 (find_package)


CMake Warning at CMakeLists.txt:33 (find_package):
  Found package configuration file:

    /nix/store/mkmcw4r01aqlyah1rb4fgk87i0hm7vw7-kaccounts-integration-21.08.0/lib/cmake/KAccounts/KAccountsConfig.cmake

  but it set KAccounts_FOUND to FALSE so package "KAccounts" is considered to
  be NOT FOUND.  Reason given by package:

  KAccounts could not be found because dependency AccountsQt5 could not be
  found.
```

```diff
diff --git a/pkgs/development/libraries/kde-frameworks/purpose.nix b/pkgs/development/libraries/kde-frameworks/purpose.nix
index 7e4d002e2a1..0f376ce9ec3 100644
--- a/pkgs/development/libraries/kde-frameworks/purpose.nix
+++ b/pkgs/development/libraries/kde-frameworks/purpose.nix
@@ -1,14 +1,14 @@
 {
-  mkDerivation, extra-cmake-modules, qtbase
-, qtdeclarative, kconfig, kcoreaddons, ki18n, kio, kirigami2
-, fetchpatch
+  mkDerivation, extra-cmake-modules, intltool, qtbase
+, accounts-qt, qtdeclarative, kaccounts-integration, kconfig, kcoreaddons, ki18n, kio, kirigami2
+, fetchpatch, signond
 }:
 
 mkDerivation {
   name = "purpose";
-  nativeBuildInputs = [ extra-cmake-modules ];
+  nativeBuildInputs = [ extra-cmake-modules intltool ];
   buildInputs = [
-    qtbase qtdeclarative kconfig kcoreaddons
-    ki18n kio kirigami2
+    qtbase accounts-qt qtdeclarative kaccounts-integration kconfig kcoreaddons
+    ki18n kio kirigami2 signond
   ];
 }
```

Furthermore, `purpose` complains about missing runtime dependencies, but I wasn't able to properly fix this (`qmlplugindump` seems to be unable to find them even when specified) and I'm not sure, what kind of functionality by the absence of them is affected:
```
-- The following RUNTIME packages have not been found:

 * Ubuntu.OnlineAccounts-QMLModule, QML module 'Ubuntu.OnlineAccounts' is a runtime dependency.
 * org.kde.kdeconnect-QMLModule, QML module 'org.kde.kdeconnect' is a runtime dependency.
 * org.kde.kquickcontrolsaddons-QMLModule, QML module 'org.kde.kquickcontrolsaddons' is a runtime dependency.
```
