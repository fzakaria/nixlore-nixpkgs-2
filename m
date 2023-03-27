From: "Ilya Elenskiy" <i.elenskiy@tu-bs.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] qucs-s: Qt5->Qt6
Date: Mon, 27 Mar 2023 12:09:08 +0000
Message-ID: <223378.patch.0331e5c4e60a@nixpkgs.nixlore.dev>
In-Reply-To: <223378@nixpkgs.nixlore.dev>
References: <223378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223378/commits/0331e5c4e60a70867231484c8f2f13e2f6020667
X-GitHub-Login: evilmav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/electronics/qucs-s/default.nix | 7 ++++++-
 pkgs/top-level/all-packages.nix                          | 2 +-
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/electronics/qucs-s/default.nix b/pkgs/applications/science/electronics/qucs-s/default.nix
index d4d20edd6a07..2a8995a68ea0 100644
--- a/pkgs/applications/science/electronics/qucs-s/default.nix
+++ b/pkgs/applications/science/electronics/qucs-s/default.nix
@@ -5,6 +5,7 @@
 , bison
 , qtbase
 , qttools
+, qtsvg
 , wrapQtAppsHook
 , libX11
 , cmake
@@ -26,13 +27,17 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ wrapQtAppsHook cmake ];
-  buildInputs = [ flex bison qtbase qttools libX11 gperf adms ] ++ kernels;
+  buildInputs = [ flex bison qtbase qttools qtsvg libX11 gperf adms ] ++ kernels;
 
   # Make custom kernels avaible from qucs-s
   qtWrapperArgs = [ "--prefix" "PATH" ":" (lib.makeBinPath kernels) ];
 
   QTDIR = qtbase.dev;
 
+  # Use Qt6 rather then 5. This can be removed starting from 1.0.2,
+  # see https://github.com/ra3xdh/qucs_s/commit/888feebcebfc373398b40c9b35ebabf27a87edd7
+  cmakeFlags = [ "-DWITH_QT6=ON" ];
+
   doInstallCheck = true;
   installCheck = ''
     $out/bin/qucs-s --version
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2c2643b32468..4681a5218f92 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37557,7 +37557,7 @@ with pkgs;
 
   qucs = callPackage ../applications/science/electronics/qucs { };
 
-  qucs-s = libsForQt5.callPackage ../applications/science/electronics/qucs-s { };
+  qucs-s = qt6Packages.callPackage ../applications/science/electronics/qucs-s { };
 
   xcircuit = callPackage ../applications/science/electronics/xcircuit { };
 
