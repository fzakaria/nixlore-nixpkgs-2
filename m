From: "Noah D. Brenowitz" <nbren12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.matplotlib: fix darwin qhull
Date: Thu, 27 May 2021 04:57:53 +0000
Message-ID: <124568.patch.ceb35e4a9173@nixpkgs.nixlore.dev>
In-Reply-To: <124568@nixpkgs.nixlore.dev>
References: <124568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124568/commits/ceb35e4a9173c5a0f3987ad10dac0776ec278c27
X-GitHub-Login: nbren12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Matplotlib was not correctly linking against the qhull library, causing
failing builds in downstream packages like cartopy
(https://hydra.nixos.org/build/144122509/nixlog/1).
---
 pkgs/development/python-modules/matplotlib/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
index 12ef896117ab..d483d3d959b0 100644
--- a/pkgs/development/python-modules/matplotlib/default.nix
+++ b/pkgs/development/python-modules/matplotlib/default.nix
@@ -10,6 +10,7 @@
 # required for headless detection
 , libX11, wayland
 , Cocoa
+, python
 }:
 
 let
@@ -80,6 +81,15 @@ buildPythonPackage rec {
   # order for all of the tests to pass.
   doCheck = false;
 
+  pythonImportsCheck = [ "matplotlib" "matplotlib.pyplot" "matplotlib._qhull" ];
+
+  postInstall = lib.optionalString stdenv.isDarwin ''
+    # Fix paths to libqhull library. Its path is prefixed with "lib/"
+    install_name_tool -change lib/libqhull_r.8.0.dylib \
+      ${qhull}/lib/libqhull_r.8.0.dylib \
+      $out/${python.sitePackages}/matplotlib/_qhull.*.so
+  '';
+
   meta = with lib; {
     description = "Python plotting library, making publication quality plots";
     homepage    = "https://matplotlib.org/";
