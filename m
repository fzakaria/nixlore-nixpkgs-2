From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] kde-frameworks.kdesu: move to its own directory
Date: Tue, 25 Aug 2020 11:18:39 +0000
Message-ID: <96272.patch.77865c846fea@nixpkgs.nixlore.dev>
In-Reply-To: <96272@nixpkgs.nixlore.dev>
References: <96272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96272/commits/77865c846fea084f25c149dec1407c4ec89e7e2b
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/kde-frameworks/default.nix      |  2 +-
 ...desu-search-for-wrapped-daemon-first.patch | 38 -------------------
 .../libraries/kde-frameworks/kdesu.nix        | 15 --------
 .../kde-frameworks/kdesu/default.nix          | 15 ++++++++
 ...desu-search-for-wrapped-daemon-first.patch | 38 +++++++++++++++++++
 5 files changed, 54 insertions(+), 54 deletions(-)
 delete mode 100644 pkgs/development/libraries/kde-frameworks/kdesu-search-for-wrapped-daemon-first.patch
 delete mode 100644 pkgs/development/libraries/kde-frameworks/kdesu.nix
 create mode 100644 pkgs/development/libraries/kde-frameworks/kdesu/default.nix
 create mode 100644 pkgs/development/libraries/kde-frameworks/kdesu/kdesu-search-for-wrapped-daemon-first.patch

diff --git a/pkgs/development/libraries/kde-frameworks/default.nix b/pkgs/development/libraries/kde-frameworks/default.nix
index 9ac3ed11b496..f40747728673 100644
--- a/pkgs/development/libraries/kde-frameworks/default.nix
+++ b/pkgs/development/libraries/kde-frameworks/default.nix
@@ -149,7 +149,7 @@ let
       kdeclarative = callPackage ./kdeclarative.nix {};
       kded = callPackage ./kded.nix {};
       kdesignerplugin = callPackage ./kdesignerplugin.nix {};
-      kdesu = callPackage ./kdesu.nix {};
+      kdesu = callPackage ./kdesu {};
       kdewebkit = callPackage ./kdewebkit.nix {};
       kemoticons = callPackage ./kemoticons.nix {};
       kglobalaccel = callPackage ./kglobalaccel.nix {};
diff --git a/pkgs/development/libraries/kde-frameworks/kdesu-search-for-wrapped-daemon-first.patch b/pkgs/development/libraries/kde-frameworks/kdesu-search-for-wrapped-daemon-first.patch
deleted file mode 100644
index ffc7edadfabd..000000000000
--- a/pkgs/development/libraries/kde-frameworks/kdesu-search-for-wrapped-daemon-first.patch
+++ /dev/null
@@ -1,38 +0,0 @@
-From 01af4d2a098e5819c09bca37568941dcd4b89d0b Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?Jos=C3=A9=20Romildo=20Malaquias?= <malaquias@gmail.com>
-Date: Thu, 16 Jul 2020 13:21:42 -0300
-Subject: [PATCH] Search for the daemon first in /run/wrappers/bin
-
-If looking first in libexec, the eventually wrapped one in
-/run/wrappers/bin can not be found.
----
- src/client.cpp | 13 ++++++++-----
- 1 file changed, 8 insertions(+), 5 deletions(-)
-
-diff --git a/src/client.cpp b/src/client.cpp
-index 44fbacd..6b5abf5 100644
---- a/src/client.cpp
-+++ b/src/client.cpp
-@@ -378,11 +378,14 @@ int KDEsuClient::stopServer()
- 
- static QString findDaemon()
- {
--    QString daemon = QFile::decodeName(CMAKE_INSTALL_FULL_LIBEXECDIR_KF5 "/kdesud");
--    if (!QFile::exists(daemon)) { // if not in libexec, find it in PATH
--        daemon = QStandardPaths::findExecutable(QStringLiteral("kdesud"));
--        if (daemon.isEmpty()) {
--            qWarning() << "kdesud daemon not found.";
-+    QString daemon = QFile::decodeName("/run/wrappers/bin/kdesud");
-+    if (!QFile::exists(daemon)) { // if not in wrappers
-+        daemon = QFile::decodeName(CMAKE_INSTALL_FULL_LIBEXECDIR_KF5 "/kdesud");
-+        if (!QFile::exists(daemon)) { // if not in libexec, find it in PATH
-+            daemon = QStandardPaths::findExecutable(QStringLiteral("kdesud"));
-+            if (daemon.isEmpty()) {
-+                qWarning() << "kdesud daemon not found.";
-+            }
-         }
-     }
-     return daemon;
--- 
-2.27.0
-
diff --git a/pkgs/development/libraries/kde-frameworks/kdesu.nix b/pkgs/development/libraries/kde-frameworks/kdesu.nix
deleted file mode 100644
index cd7055c4ea82..000000000000
--- a/pkgs/development/libraries/kde-frameworks/kdesu.nix
+++ /dev/null
@@ -1,15 +0,0 @@
-{
-  mkDerivation, lib,
-  extra-cmake-modules,
-  kcoreaddons, ki18n, kpty, kservice, qtbase,
-}:
-
-mkDerivation {
-  name = "kdesu";
-  meta = { maintainers = [ lib.maintainers.ttuegel ]; };
-  nativeBuildInputs = [ extra-cmake-modules ];
-  buildInputs = [ kcoreaddons ki18n kpty kservice qtbase ];
-  propagatedBuildInputs = [ kpty ];
-  outputs = [ "out" "dev" ];
-  patches = [ ./kdesu-search-for-wrapped-daemon-first.patch ];
-}
diff --git a/pkgs/development/libraries/kde-frameworks/kdesu/default.nix b/pkgs/development/libraries/kde-frameworks/kdesu/default.nix
new file mode 100644
index 000000000000..cd7055c4ea82
--- /dev/null
+++ b/pkgs/development/libraries/kde-frameworks/kdesu/default.nix
@@ -0,0 +1,15 @@
+{
+  mkDerivation, lib,
+  extra-cmake-modules,
+  kcoreaddons, ki18n, kpty, kservice, qtbase,
+}:
+
+mkDerivation {
+  name = "kdesu";
+  meta = { maintainers = [ lib.maintainers.ttuegel ]; };
+  nativeBuildInputs = [ extra-cmake-modules ];
+  buildInputs = [ kcoreaddons ki18n kpty kservice qtbase ];
+  propagatedBuildInputs = [ kpty ];
+  outputs = [ "out" "dev" ];
+  patches = [ ./kdesu-search-for-wrapped-daemon-first.patch ];
+}
diff --git a/pkgs/development/libraries/kde-frameworks/kdesu/kdesu-search-for-wrapped-daemon-first.patch b/pkgs/development/libraries/kde-frameworks/kdesu/kdesu-search-for-wrapped-daemon-first.patch
new file mode 100644
index 000000000000..ffc7edadfabd
--- /dev/null
+++ b/pkgs/development/libraries/kde-frameworks/kdesu/kdesu-search-for-wrapped-daemon-first.patch
@@ -0,0 +1,38 @@
+From 01af4d2a098e5819c09bca37568941dcd4b89d0b Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Jos=C3=A9=20Romildo=20Malaquias?= <malaquias@gmail.com>
+Date: Thu, 16 Jul 2020 13:21:42 -0300
+Subject: [PATCH] Search for the daemon first in /run/wrappers/bin
+
+If looking first in libexec, the eventually wrapped one in
+/run/wrappers/bin can not be found.
+---
+ src/client.cpp | 13 ++++++++-----
+ 1 file changed, 8 insertions(+), 5 deletions(-)
+
+diff --git a/src/client.cpp b/src/client.cpp
+index 44fbacd..6b5abf5 100644
+--- a/src/client.cpp
++++ b/src/client.cpp
+@@ -378,11 +378,14 @@ int KDEsuClient::stopServer()
+ 
+ static QString findDaemon()
+ {
+-    QString daemon = QFile::decodeName(CMAKE_INSTALL_FULL_LIBEXECDIR_KF5 "/kdesud");
+-    if (!QFile::exists(daemon)) { // if not in libexec, find it in PATH
+-        daemon = QStandardPaths::findExecutable(QStringLiteral("kdesud"));
+-        if (daemon.isEmpty()) {
+-            qWarning() << "kdesud daemon not found.";
++    QString daemon = QFile::decodeName("/run/wrappers/bin/kdesud");
++    if (!QFile::exists(daemon)) { // if not in wrappers
++        daemon = QFile::decodeName(CMAKE_INSTALL_FULL_LIBEXECDIR_KF5 "/kdesud");
++        if (!QFile::exists(daemon)) { // if not in libexec, find it in PATH
++            daemon = QStandardPaths::findExecutable(QStringLiteral("kdesud"));
++            if (daemon.isEmpty()) {
++                qWarning() << "kdesud daemon not found.";
++            }
+         }
+     }
+     return daemon;
+-- 
+2.27.0
+
