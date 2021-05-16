From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] organicmaps: 2021.07.08-3 -> 2021.08.19-11-android
Date: Sun, 16 May 2021 16:42:47 +0000
Message-ID: <123259.patch.a7b1cc19b4b6@nixpkgs.nixlore.dev>
In-Reply-To: <123259@nixpkgs.nixlore.dev>
References: <123259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123259/commits/a7b1cc19b4b6e23ee95695bb9719f3beb09d7d0e
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/organicmaps/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/organicmaps/default.nix b/pkgs/applications/misc/organicmaps/default.nix
index 1607f6bfda7f..5c7190c5769a 100644
--- a/pkgs/applications/misc/organicmaps/default.nix
+++ b/pkgs/applications/misc/organicmaps/default.nix
@@ -12,18 +12,19 @@
 , qtbase
 , qtsvg
 , libGLU
+, libGL
 , zlib
 }:
 
 mkDerivation rec {
   pname = "organicmaps";
-  version = "2021.07.08-3";
+  version = "2021.08.19-11-android";
 
   src = fetchFromGitHub {
     owner = "organicmaps";
     repo = "organicmaps";
     rev = version;
-    sha256 = "sha256-R53q+g7WZ//Wk5EGVZn1pyCU+C/DunhDKOIo8k37gdE=";
+    sha256 = "sha256-LNW6YBBr+QoTygZ1ITt5ug8z7iVKrZvUK+noOVxQiUE=";
     fetchSubmodules = true;
   };
 
@@ -46,6 +47,7 @@ mkDerivation rec {
     qtbase
     qtsvg
     libGLU
+    libGL
     zlib
   ];
 
@@ -54,6 +56,8 @@ mkDerivation rec {
     bash ./configure.sh
   '';
 
+  NIX_LDFLAGS = "-lGL";
+
   postInstall = ''
     install -Dm755 OMaps $out/bin/OMaps
     # Tell the program that the read-only and the read-write data locations
