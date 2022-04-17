From: "Julian Stecklina" <julian.stecklina@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webkitgtk: disable hardware acceleration
Date: Sun, 17 Apr 2022 14:51:05 +0000
Message-ID: <169058.patch.6bee0550531b@nixpkgs.nixlore.dev>
In-Reply-To: <169058@nixpkgs.nixlore.dev>
References: <169058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169058/commits/6bee0550531bf20a7e291393ded04402c3808b30
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the update to 2.36, webkitgtk enables hardware acceleration by
default. This causes problems in applications like Evolution on
specific hardware platforms (Intel Tiger Lake), where HTML views
become empty grey panes.
---
 pkgs/development/libraries/webkitgtk/default.nix    |  4 ++++
 .../libraries/webkitgtk/disable-compositing.patch   | 13 +++++++++++++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/development/libraries/webkitgtk/disable-compositing.patch

diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
index a7be55fbffb8..0504969a9060 100644
--- a/pkgs/development/libraries/webkitgtk/default.nix
+++ b/pkgs/development/libraries/webkitgtk/default.nix
@@ -82,6 +82,10 @@ stdenv.mkDerivation rec {
       inherit (addOpenGLRunpath) driverLink;
     })
     ./libglvnd-headers.patch
+
+    # The upgrade to 2.36 has enabled hardware acceleration by
+    # default. This causes problems. See #168645.
+    ./disable-compositing.patch
   ];
 
   preConfigure = lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
diff --git a/pkgs/development/libraries/webkitgtk/disable-compositing.patch b/pkgs/development/libraries/webkitgtk/disable-compositing.patch
new file mode 100644
index 000000000000..c42ba298843b
--- /dev/null
+++ b/pkgs/development/libraries/webkitgtk/disable-compositing.patch
@@ -0,0 +1,13 @@
+diff --git a/Source/WebKit/UIProcess/gtk/HardwareAccelerationManager.cpp b/Source/WebKit/UIProcess/gtk/HardwareAccelerationManager.cpp
+index 8f10c7e611b7..9c827a4d6d75 100644
+--- a/Source/WebKit/UIProcess/gtk/HardwareAccelerationManager.cpp
++++ b/Source/WebKit/UIProcess/gtk/HardwareAccelerationManager.cpp
+@@ -38,7 +38,7 @@ HardwareAccelerationManager& HardwareAccelerationManager::singleton()
+ }
+ 
+ HardwareAccelerationManager::HardwareAccelerationManager()
+-    : m_canUseHardwareAcceleration(true)
++    : m_canUseHardwareAcceleration(false)
+     , m_forceHardwareAcceleration(false)
+ {
+ #if !ENABLE(WEBGL)
