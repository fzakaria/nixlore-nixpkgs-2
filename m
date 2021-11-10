From: =?utf-8?q?Andr=C3=A9_Vitor_de_Lima_Matos?= <andre.vmatos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] plasma-workspace: remove patch merged upstream
Date: Wed, 10 Nov 2021 11:45:51 +0000
Message-ID: <145347.patch.b654f383f9e7@nixpkgs.nixlore.dev>
In-Reply-To: <145347@nixpkgs.nixlore.dev>
References: <145347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145347/commits/b654f383f9e7759d7ad842b5dccc8c4b82313e20
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0003-startkde-unit-detection.patch          | 17 -----------------
 .../plasma-5/plasma-workspace/default.nix       |  1 -
 2 files changed, 18 deletions(-)
 delete mode 100644 pkgs/desktops/plasma-5/plasma-workspace/0003-startkde-unit-detection.patch

diff --git a/pkgs/desktops/plasma-5/plasma-workspace/0003-startkde-unit-detection.patch b/pkgs/desktops/plasma-5/plasma-workspace/0003-startkde-unit-detection.patch
deleted file mode 100644
index 57779b3f559d..000000000000
--- a/pkgs/desktops/plasma-5/plasma-workspace/0003-startkde-unit-detection.patch
+++ /dev/null
@@ -1,17 +0,0 @@
-diff --git a/startkde/startplasma.cpp b/startkde/startplasma.cpp
-index a17967b47..6e6141b48 100644
---- a/startkde/startplasma.cpp
-+++ b/startkde/startplasma.cpp
-@@ -431,7 +431,11 @@ bool hasSystemdService(const QString &serviceName)
-                                               QStringLiteral("/org/freedesktop/systemd1"),
-                                               QStringLiteral("org.freedesktop.systemd1.Manager"),
-                                               QStringLiteral("ListUnitFilesByPatterns"));
--    msg << QStringList({QStringLiteral("enabled"), QStringLiteral("static")}) << QStringList({serviceName});
-+    msg << QStringList({QStringLiteral("enabled"),
-+                        QStringLiteral("static"),
-+                        QStringLiteral("linked"),
-+                        QStringLiteral("linked-runtime")});
-+    msg << QStringList({serviceName});
-     QDBusReply<QList<QPair<QString, QString>>> reply = QDBusConnection::sessionBus().call(msg);
-     if (!reply.isValid()) {
-         return false;
diff --git a/pkgs/desktops/plasma-5/plasma-workspace/default.nix b/pkgs/desktops/plasma-5/plasma-workspace/default.nix
index 927ca7debc29..fac10cf31d41 100644
--- a/pkgs/desktops/plasma-5/plasma-workspace/default.nix
+++ b/pkgs/desktops/plasma-5/plasma-workspace/default.nix
@@ -52,7 +52,6 @@ mkDerivation {
   patches = [
     ./0001-startkde.patch
     ./0002-absolute-wallpaper-install-dir.patch
-    ./0003-startkde-unit-detection.patch
   ];
 
   # QT_INSTALL_BINS refers to qtbase, and qdbus is in qttools
