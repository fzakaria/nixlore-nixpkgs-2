From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] lomiri-app-launch
Date: Wed, 21 Dec 2022 09:26:04 +0000
Message-ID: <207080.patch.9141029eec97@nixpkgs.nixlore.dev>
In-Reply-To: <207080@nixpkgs.nixlore.dev>
References: <207080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207080/commits/9141029eec971c6f16fbdf265b6ed27f6420876f
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lomiri/core/lomiri-app-launch/default.nix | 52 +++++++++++++++++++
 pkgs/development/libraries/qtmir/default.nix  |  4 +-
 pkgs/top-level/all-packages.nix               |  1 +
 3 files changed, 55 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/desktops/lomiri/core/lomiri-app-launch/default.nix

diff --git a/pkgs/desktops/lomiri/core/lomiri-app-launch/default.nix b/pkgs/desktops/lomiri/core/lomiri-app-launch/default.nix
new file mode 100644
index 000000000000..eb289ff7102a
--- /dev/null
+++ b/pkgs/desktops/lomiri/core/lomiri-app-launch/default.nix
@@ -0,0 +1,52 @@
+{ lib
+, pkgs
+, stdenv
+, fetchFromGitLab
+, cmake
+, extra-cmake-modules
+, gobject-introspection
+, pcre2
+, lttng-ust
+, json-glib
+, zeitgeist
+, lomiri-click
+}:
+
+stdenv.mkDerivation rec {
+  pname = "lomiri-app-launch";
+  version = "unstable-2022-12-12";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.com";
+    owner = "ubports";
+    repo = "development/core/lomiri-app-launch";
+    rev = "4ed38ca23627e1d07626b3bb4b2c62115f3d3354";
+    sha256 = "sha256-x06mNCg+xlekcAn2GYJ/XJZow1iFPrbIJWwwv39BR04=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+  ];
+
+  buildInputs = [
+    gobject-introspection
+    pcre2
+    lttng-ust
+    json-glib
+    zeitgeist
+    lomiri-click
+  ];
+
+  cmakeFlags = [
+    "-DLOMIRI_APP_LAUNCH_ARCH=x86_64-linux-gnu"
+  ];
+
+  meta = with lib; {
+    description = "Session init system job for launching applications";
+    homepage = "https://gitlab.com/ubports/development/core/lomiri-app-launch";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ onny ];
+  };
+
+}
diff --git a/pkgs/development/libraries/qtmir/default.nix b/pkgs/development/libraries/qtmir/default.nix
index 7c1a65742890..267fee54762c 100644
--- a/pkgs/development/libraries/qtmir/default.nix
+++ b/pkgs/development/libraries/qtmir/default.nix
@@ -7,8 +7,8 @@
 , qtsensors
 , mir
 , libuuid
-#, mirclient
 , process-cpp
+, lomiri-app-launch
 }:
 
 mkDerivation rec {
@@ -36,8 +36,8 @@ mkDerivation rec {
     qtsensors
     mir
     libuuid
-    #mirclient
     process-cpp
+    lomiri-app-launch
   ];
 
   meta = with lib; {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0a052e65133e..5ad074ffacc3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9322,6 +9322,7 @@ with pkgs;
 
   lomiri = libsForQt5.callPackage ../desktops/lomiri { };
   lomiri-api = callPackage ../desktops/lomiri/core/lomiri-api { };
+  lomiri-app-launch = callPackage ../desktops/lomiri/core/lomiri-app-launch { };
 
   longview = callPackage ../servers/monitoring/longview { };
 
