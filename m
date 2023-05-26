From: "Tungsten842" <886724vf@anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openrgb: build with qt6
Date: Fri, 26 May 2023 09:45:08 +0000
Message-ID: <234185.patch.a5050297fb7b@nixpkgs.nixlore.dev>
In-Reply-To: <234185@nixpkgs.nixlore.dev>
References: <234185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234185/commits/a5050297fb7bfb153dd97b2187a04f0b261706f9
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/openrgb/default.nix | 5 ++++-
 pkgs/top-level/all-packages.nix            | 6 +++---
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/openrgb/default.nix b/pkgs/applications/misc/openrgb/default.nix
index 88b1d65aca81..a26b5e03efe7 100644
--- a/pkgs/applications/misc/openrgb/default.nix
+++ b/pkgs/applications/misc/openrgb/default.nix
@@ -10,6 +10,7 @@
 , mbedtls_2
 , qtbase
 , qttools
+, qtwayland
 , symlinkJoin
 , openrgb
 }:
@@ -26,12 +27,14 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ qmake pkg-config wrapQtAppsHook ];
-  buildInputs = [ libusb1 hidapi mbedtls_2 qtbase qttools ];
+  buildInputs = [ libusb1 hidapi mbedtls_2 qtbase qttools qtwayland ];
 
   postPatch = ''
     patchShebangs scripts/build-udev-rules.sh
     substituteInPlace scripts/build-udev-rules.sh \
       --replace /bin/chmod "${coreutils}/bin/chmod"
+    substituteInPlace OpenRGB.pro \
+      --replace "lrelease" "${qttools.dev}/bin/lrelease"
   '';
 
   doInstallCheck = true;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 26e08cfb6996..d43fd0e21973 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10830,16 +10830,16 @@ with pkgs;
 
   openresolv = callPackage ../tools/networking/openresolv { };
 
-  openrgb = libsForQt5.callPackage ../applications/misc/openrgb { };
+  openrgb = qt6Packages.callPackage ../applications/misc/openrgb { };
 
   openrgb-with-all-plugins = openrgb.withPlugins [
     openrgb-plugin-effects
     openrgb-plugin-hardwaresync
   ];
 
-  openrgb-plugin-effects = libsForQt5.callPackage ../applications/misc/openrgb-plugins/effects { };
+  openrgb-plugin-effects = qt6Packages.callPackage ../applications/misc/openrgb-plugins/effects { };
 
-  openrgb-plugin-hardwaresync = libsForQt5.callPackage ../applications/misc/openrgb-plugins/hardwaresync { };
+  openrgb-plugin-hardwaresync = qt6Packages.callPackage ../applications/misc/openrgb-plugins/hardwaresync { };
 
   openrussian-cli = callPackage ../misc/openrussian-cli {
     lua = lua5_3;
