From: "oxalica" <oxalicc@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] plasma-workspace: fix systemd unit detection
Date: Mon, 01 Nov 2021 10:52:07 +0000
Message-ID: <144098.patch.7fd4fc1f355f@nixpkgs.nixlore.dev>
In-Reply-To: <144098@nixpkgs.nixlore.dev>
References: <144098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144098/commits/7fd4fc1f355f7fcab5fecc05abeec9bc039af7e2
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our units are links in systemd unit directory, which reports state `linked` or
`linked-runtime`. This fixes systemdBoot config and the option
`services.xserver.desktopManager.plasma5.runUsingSystemd` for plasma 5.23.
---
 .../0003-startkde-unit-detection.patch          | 17 +++++++++++++++++
 .../plasma-5/plasma-workspace/default.nix       |  1 +
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/desktops/plasma-5/plasma-workspace/0003-startkde-unit-detection.patch

diff --git a/pkgs/desktops/plasma-5/plasma-workspace/0003-startkde-unit-detection.patch b/pkgs/desktops/plasma-5/plasma-workspace/0003-startkde-unit-detection.patch
new file mode 100644
index 000000000000..57779b3f559d
--- /dev/null
+++ b/pkgs/desktops/plasma-5/plasma-workspace/0003-startkde-unit-detection.patch
@@ -0,0 +1,17 @@
+diff --git a/startkde/startplasma.cpp b/startkde/startplasma.cpp
+index a17967b47..6e6141b48 100644
+--- a/startkde/startplasma.cpp
++++ b/startkde/startplasma.cpp
+@@ -431,7 +431,11 @@ bool hasSystemdService(const QString &serviceName)
+                                               QStringLiteral("/org/freedesktop/systemd1"),
+                                               QStringLiteral("org.freedesktop.systemd1.Manager"),
+                                               QStringLiteral("ListUnitFilesByPatterns"));
+-    msg << QStringList({QStringLiteral("enabled"), QStringLiteral("static")}) << QStringList({serviceName});
++    msg << QStringList({QStringLiteral("enabled"),
++                        QStringLiteral("static"),
++                        QStringLiteral("linked"),
++                        QStringLiteral("linked-runtime")});
++    msg << QStringList({serviceName});
+     QDBusReply<QList<QPair<QString, QString>>> reply = QDBusConnection::sessionBus().call(msg);
+     if (!reply.isValid()) {
+         return false;
diff --git a/pkgs/desktops/plasma-5/plasma-workspace/default.nix b/pkgs/desktops/plasma-5/plasma-workspace/default.nix
index 17d4bc15e09e..f44becda9020 100644
--- a/pkgs/desktops/plasma-5/plasma-workspace/default.nix
+++ b/pkgs/desktops/plasma-5/plasma-workspace/default.nix
@@ -52,6 +52,7 @@ mkDerivation {
   patches = [
     ./0001-startkde.patch
     ./0002-absolute-wallpaper-install-dir.patch
+    ./0003-startkde-unit-detection.patch
     # Included in 5.23.2
     (fetchpatch {
       name = "ignore-placeholder-screens";
