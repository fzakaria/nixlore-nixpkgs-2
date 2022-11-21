From: "apfelkuchen06" <apfelkuchen@hrnz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsForQt515.solid: patch binary search paths
Date: Mon, 21 Nov 2022 16:54:48 +0000
Message-ID: <202210.patch.9a8481780b31@nixpkgs.nixlore.dev>
In-Reply-To: <202210@nixpkgs.nixlore.dev>
References: <202210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202210/commits/9a8481780b31e101dc941a3d619ce4803dc5d525
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds "/run/wrappers/bin" to a hardcoded list of search paths.
This is neccessary to mount filesystems configured in /etc/fstab in
dolphin (for example network shares that are not always mounted).

Fixes #188098.
---
 .../libraries/kde-frameworks/default.nix        |  2 +-
 .../libraries/kde-frameworks/solid.nix          | 13 -------------
 .../libraries/kde-frameworks/solid/default.nix  | 14 ++++++++++++++
 .../kde-frameworks/solid/fix-search-path.patch  | 17 +++++++++++++++++
 4 files changed, 32 insertions(+), 14 deletions(-)
 delete mode 100644 pkgs/development/libraries/kde-frameworks/solid.nix
 create mode 100644 pkgs/development/libraries/kde-frameworks/solid/default.nix
 create mode 100644 pkgs/development/libraries/kde-frameworks/solid/fix-search-path.patch

diff --git a/pkgs/development/libraries/kde-frameworks/default.nix b/pkgs/development/libraries/kde-frameworks/default.nix
index 516f1ea8850f..1e8ce2dd5227 100644
--- a/pkgs/development/libraries/kde-frameworks/default.nix
+++ b/pkgs/development/libraries/kde-frameworks/default.nix
@@ -128,7 +128,7 @@ let
       oxygen-icons5 = callPackage ./oxygen-icons5.nix {};
       prison = callPackage ./prison.nix {};
       qqc2-desktop-style = callPackage ./qqc2-desktop-style.nix {};
-      solid = callPackage ./solid.nix {};
+      solid = callPackage ./solid {};
       sonnet = callPackage ./sonnet.nix {};
       syntax-highlighting = callPackage ./syntax-highlighting.nix {};
       threadweaver = callPackage ./threadweaver.nix {};
diff --git a/pkgs/development/libraries/kde-frameworks/solid.nix b/pkgs/development/libraries/kde-frameworks/solid.nix
deleted file mode 100644
index 69ef8c8adca3..000000000000
--- a/pkgs/development/libraries/kde-frameworks/solid.nix
+++ /dev/null
@@ -1,13 +0,0 @@
-{
-  mkDerivation,
-  bison, extra-cmake-modules, flex,
-  media-player-info, qtbase, qtdeclarative, qttools
-}:
-
-mkDerivation {
-  pname = "solid";
-  nativeBuildInputs = [ bison extra-cmake-modules flex media-player-info ];
-  buildInputs = [ qtdeclarative qttools ];
-  propagatedBuildInputs = [ qtbase ];
-  propagatedUserEnvPkgs = [ media-player-info ];
-}
diff --git a/pkgs/development/libraries/kde-frameworks/solid/default.nix b/pkgs/development/libraries/kde-frameworks/solid/default.nix
new file mode 100644
index 000000000000..8c39025e9457
--- /dev/null
+++ b/pkgs/development/libraries/kde-frameworks/solid/default.nix
@@ -0,0 +1,14 @@
+{
+  mkDerivation,
+  bison, extra-cmake-modules, flex,
+  media-player-info, qtbase, qtdeclarative, qttools
+}:
+
+mkDerivation {
+  pname = "solid";
+  patches = [ ./fix-search-path.patch ];
+  nativeBuildInputs = [ bison extra-cmake-modules flex media-player-info ];
+  buildInputs = [ qtdeclarative qttools ];
+  propagatedBuildInputs = [ qtbase ];
+  propagatedUserEnvPkgs = [ media-player-info ];
+}
diff --git a/pkgs/development/libraries/kde-frameworks/solid/fix-search-path.patch b/pkgs/development/libraries/kde-frameworks/solid/fix-search-path.patch
new file mode 100644
index 000000000000..010aa1f3efcc
--- /dev/null
+++ b/pkgs/development/libraries/kde-frameworks/solid/fix-search-path.patch
@@ -0,0 +1,17 @@
+diff --git a/src/solid/devices/backends/fstab/fstabhandling.cpp b/src/solid/devices/backends/fstab/fstabhandling.cpp
+index ac2a628..7ee46cc 100644
+--- a/src/solid/devices/backends/fstab/fstabhandling.cpp
++++ b/src/solid/devices/backends/fstab/fstabhandling.cpp
+@@ -275,7 +275,11 @@ bool Solid::Backends::Fstab::FstabHandling::callSystemCommand(const QString &com
+                                                               const QObject *receiver,
+                                                               std::function<void(QProcess *)> callback)
+ {
+-    static const QStringList searchPaths{QStringLiteral("/sbin"), QStringLiteral("/bin"), QStringLiteral("/usr/sbin"), QStringLiteral("/usr/bin")};
++    static const QStringList searchPaths{QStringLiteral("/run/wrappers/bin"),
++                                         QStringLiteral("/sbin"),
++                                         QStringLiteral("/bin"),
++                                         QStringLiteral("/usr/sbin"),
++                                         QStringLiteral("/usr/bin")};
+     static const QString joinedPaths = searchPaths.join(QLatin1Char(':'));
+     const QString exec = QStandardPaths::findExecutable(commandName, searchPaths);
+     if (exec.isEmpty()) {
