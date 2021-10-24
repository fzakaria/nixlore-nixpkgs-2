From: =?utf-8?q?Merlin_G=C3=B6ttlinger?= <megoettlinger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] icesl: 2.1.10 -> 2.4.1
Date: Sun, 24 Oct 2021 12:11:28 +0000
Message-ID: <142739.patch.59a1b3950b87@nixpkgs.nixlore.dev>
In-Reply-To: <142739@nixpkgs.nixlore.dev>
References: <142739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142739/commits/59a1b3950b8789ec47f3b7542464b70cea3cc00d
X-GitHub-Login: mgttlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/icesl/default.nix | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/misc/icesl/default.nix b/pkgs/applications/misc/icesl/default.nix
index 5c50ac245381..a162bcb48a76 100644
--- a/pkgs/applications/misc/icesl/default.nix
+++ b/pkgs/applications/misc/icesl/default.nix
@@ -1,22 +1,25 @@
-{ stdenv, lib, fetchzip, freeglut, libXmu, libXi, libX11, libICE, libGLU, libGL, libSM, libXext, dialog, makeWrapper }:
+{ stdenv, lib, fetchzip, freeglut, libXmu, libXi, libX11, libICE, libGLU, libGL, libSM, libXext, glibc, lua, luabind, glfw, libgccjit, dialog, makeWrapper }:
 let
-  lpath = lib.makeLibraryPath [ libXmu libXi libX11 freeglut libICE libGLU libGL libSM libXext ];
+  lpath = lib.makeLibraryPath [ libXmu libXi libX11 freeglut libICE libGLU libGL libSM libXext  glibc lua glfw luabind libgccjit];
 in
 stdenv.mkDerivation rec {
   pname = "iceSL";
-  version = "2.1.10";
+  version = "2.4.1";
 
   src =  if stdenv.hostPlatform.system == "x86_64-linux" then fetchzip {
-    url = "https://gforge.inria.fr/frs/download.php/file/37268/icesl${version}-amd64.zip";
-    sha256 = "0dv3mq6wy46xk9blzzmgbdxpsjdaxid3zadfrysxlhmgl7zb2cn2";
+    url = "https://icesl.loria.fr/assets/other/download.php?build=${version}&os=amd64";
+    extension = "zip";
+    sha256 = "0rrnkqkhlsjclif5cjbf17qz64vs95ja49xarxjvq54wb4jhbs4l";
   } else if stdenv.hostPlatform.system == "i686-linux" then fetchzip {
-    url = "https://gforge.inria.fr/frs/download.php/file/37267/icesl${version}-i386.zip";
-    sha256 = "0sl54fsb2gz6dy0bwdscpdq1ab6ph5b7zald3bwzgkqsvna7p1jr";
+    url = "https://icesl.loria.fr/assets/other/download.php?build=${version}&os=i386";
+    extension = "zip";
+    sha256 = "0n2yyxzw0arkc70f0qli4n5chdlh9vc7aqizk4v7825mcglhwlyh";
   } else throw "Unsupported architecture";
 
   nativeBuildInputs = [ makeWrapper ];
   installPhase = ''
     cp -r ./ $out
+    rm $out/bin/*.so
     mkdir $out/oldbin
     mv $out/bin/IceSL-slicer $out/oldbin/IceSL-slicer
     runHook postInstall
@@ -31,7 +34,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "GPU-accelerated procedural modeler and slicer for 3D printing";
-    homepage = "http://shapeforge.loria.fr/icesl/index.html";
+    homepage = "https://icesl.loria.fr/";
     license = licenses.inria-icesl;
     platforms = [ "i686-linux" "x86_64-linux" ];
     maintainers = with maintainers; [ mgttlinger ];
