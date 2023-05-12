From: =?utf-8?q?Federico_Dami=C3=A1n_Schonborn?= <fdschonborn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] budgiePlugins.budgie-analogue-clock-applet: rename from budgie.budgie-analogue-clock-applet
Date: Fri, 12 May 2023 00:18:56 +0000
Message-ID: <231378.patch.7da8045e7ebc@nixpkgs.nixlore.dev>
In-Reply-To: <231378@nixpkgs.nixlore.dev>
References: <231378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231378/commits/7da8045e7ebceb38ed155ab47c7970a1c0b146ca
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Federico Damián Schonborn <fdschonborn@gmail.com>
---
 nixos/tests/budgie.nix                        |  2 +-
 .../budgie-analogue-clock-applet/default.nix  | 44 -------------------
 pkgs/desktops/budgie/default.nix              |  1 -
 .../budgie-analogue-clock-applet/default.nix  | 44 +++++++++++++++++++
 pkgs/desktops/budgie/plugins/default.nix      |  3 ++
 pkgs/top-level/all-packages.nix               |  1 +
 6 files changed, 49 insertions(+), 46 deletions(-)
 delete mode 100644 pkgs/desktops/budgie/budgie-analogue-clock-applet/default.nix
 create mode 100644 pkgs/desktops/budgie/plugins/budgie-analogue-clock-applet/default.nix
 create mode 100644 pkgs/desktops/budgie/plugins/default.nix

diff --git a/nixos/tests/budgie.nix b/nixos/tests/budgie.nix
index a2599572b3bf..8fe32bb26fbd 100644
--- a/nixos/tests/budgie.nix
+++ b/nixos/tests/budgie.nix
@@ -23,7 +23,7 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
     services.xserver.desktopManager.budgie = {
       enable = true;
       extraPlugins = [
-        pkgs.budgie.budgie-analogue-clock-applet
+        pkgs.budgiePlugins.budgie-analogue-clock-applet
       ];
     };
   };
diff --git a/pkgs/desktops/budgie/budgie-analogue-clock-applet/default.nix b/pkgs/desktops/budgie/budgie-analogue-clock-applet/default.nix
deleted file mode 100644
index 798992886b9b..000000000000
--- a/pkgs/desktops/budgie/budgie-analogue-clock-applet/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, meson
-, ninja
-, pkg-config
-, vala
-, budgie-desktop
-, gtk3
-, libpeas
-}:
-
-stdenv.mkDerivation rec {
-  pname = "budgie-analogue-clock-applet";
-  version = "2.0";
-
-  src = fetchFromGitHub {
-    owner = "samlane-ma";
-    repo = "analogue-clock-applet";
-    rev = "v${version}";
-    hash = "sha256-yId5bbdmELinBmZ5eISa5hQSYkeZCkix2FJ287GdcCs=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    vala
-  ];
-
-  buildInputs = [
-    budgie-desktop
-    gtk3
-    libpeas
-  ];
-
-  meta = with lib; {
-    description = "Analogue Clock Applet for the Budgie desktop";
-    homepage = "https://github.com/samlane-ma/analogue-clock-applet";
-    license = licenses.gpl3Plus;
-    maintainers = [ maintainers.federicoschonborn ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/desktops/budgie/default.nix b/pkgs/desktops/budgie/default.nix
index 8c49ac5b0234..afe954610fff 100644
--- a/pkgs/desktops/budgie/default.nix
+++ b/pkgs/desktops/budgie/default.nix
@@ -1,7 +1,6 @@
 { lib, pkgs }:
 
 lib.makeScope pkgs.newScope (self: with self; {
-  budgie-analogue-clock-applet = callPackage ./budgie-analogue-clock-applet { };
   budgie-backgrounds = callPackage ./budgie-backgrounds { };
   budgie-control-center = callPackage ./budgie-control-center { };
   budgie-desktop = callPackage ./budgie-desktop { };
diff --git a/pkgs/desktops/budgie/plugins/budgie-analogue-clock-applet/default.nix b/pkgs/desktops/budgie/plugins/budgie-analogue-clock-applet/default.nix
new file mode 100644
index 000000000000..c443cb72dd49
--- /dev/null
+++ b/pkgs/desktops/budgie/plugins/budgie-analogue-clock-applet/default.nix
@@ -0,0 +1,44 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, meson
+, ninja
+, pkg-config
+, vala
+, budgie
+, gtk3
+, libpeas
+}:
+
+stdenv.mkDerivation rec {
+  pname = "budgie-analogue-clock-applet";
+  version = "2.0";
+
+  src = fetchFromGitHub {
+    owner = "samlane-ma";
+    repo = "analogue-clock-applet";
+    rev = "v${version}";
+    hash = "sha256-yId5bbdmELinBmZ5eISa5hQSYkeZCkix2FJ287GdcCs=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    vala
+  ];
+
+  buildInputs = [
+    budgie.budgie-desktop
+    gtk3
+    libpeas
+  ];
+
+  meta = with lib; {
+    description = "Analogue Clock Applet for the Budgie desktop";
+    homepage = "https://github.com/samlane-ma/analogue-clock-applet";
+    license = licenses.gpl3Plus;
+    maintainers = [ maintainers.federicoschonborn ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/desktops/budgie/plugins/default.nix b/pkgs/desktops/budgie/plugins/default.nix
new file mode 100644
index 000000000000..290618e9924d
--- /dev/null
+++ b/pkgs/desktops/budgie/plugins/default.nix
@@ -0,0 +1,3 @@
+{ callPackage }: {
+  budgie-analogue-clock-applet = callPackage ./budgie-analogue-clock-applet { };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dbca18144b4e..77a7b19b9402 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37021,6 +37021,7 @@ with pkgs;
   arcanPackages = recurseIntoAttrs (callPackage ../desktops/arcan { });
 
   budgie = recurseIntoAttrs (callPackage ../desktops/budgie { });
+  budgiePlugins = recurseIntoAttrs (callPackage ../desktops/budgie/plugins { });
 
   cdesktopenv = callPackage ../desktops/cdesktopenv { };
 
