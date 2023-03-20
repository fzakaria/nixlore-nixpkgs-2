From: "Brian McKenna" <brian@brianmckenna.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] natron: add missing dependencies mentioned in warnings
Date: Mon, 20 Mar 2023 02:15:16 +0000
Message-ID: <222125.patch.0eede3e31860@nixpkgs.nixlore.dev>
In-Reply-To: <222125@nixpkgs.nixlore.dev>
References: <222125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222125/commits/0eede3e318601380c287408f45a55b8ba0249b0b
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/natron/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/video/natron/default.nix b/pkgs/applications/video/natron/default.nix
index 66f7ca3da2f0..cf7466dd0003 100644
--- a/pkgs/applications/video/natron/default.nix
+++ b/pkgs/applications/video/natron/default.nix
@@ -5,14 +5,15 @@
 , cmake
 , pkg-config
 , boost
-, expat
 , cairo
+, ceres-solver
+, expat
+, extra-cmake-modules
+, glog
+, libXdmcp
 , python3
 , python3Packages
-, extra-cmake-modules
 , wayland
-, glog
-, ceres-solver
 }:
 
 let
@@ -55,6 +56,7 @@ qt5.mkDerivation {
     wayland
     glog
     ceres-solver
+    libXdmcp
   ];
 
   postInstall = ''
@@ -64,7 +66,7 @@ qt5.mkDerivation {
 
   postFixup = ''
     wrapProgram $out/bin/Natron \
-      --prefix PYTHONPATH : "${python3Packages.makePythonPath [ python3Packages.pyside2 ]}" \
+      --prefix PYTHONPATH : "${python3Packages.makePythonPath [ python3Packages.qtpy python3Packages.pyside2 ]}" \
       --set-default OCIO "$out/share/OpenColorIO-Configs/blender/config.ocio"
   '';
 
