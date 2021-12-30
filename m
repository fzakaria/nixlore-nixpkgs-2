From: "Moritz Lutz" <moritz.lutz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Update prebuild.nix
Date: Thu, 30 Dec 2021 15:09:46 +0000
Message-ID: <152723.patch.eb4e03eb0309@nixpkgs.nixlore.dev>
In-Reply-To: <152723@nixpkgs.nixlore.dev>
References: <152723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152723/commits/eb4e03eb03094c4b012dd9c2d0f0a527eda7d4bf
X-GitHub-Login: lutzmor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/jetbrains-jdk/prebuild.nix      | 29 +++++--------------
 1 file changed, 8 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/compilers/jetbrains-jdk/prebuild.nix b/pkgs/development/compilers/jetbrains-jdk/prebuild.nix
index 35d38d20aebf..3b7b6ad77843 100644
--- a/pkgs/development/compilers/jetbrains-jdk/prebuild.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/prebuild.nix
@@ -3,39 +3,26 @@
 openjdk11.overrideAttrs (oldAttrs: rec {
   pname = "jetbrains-jdk";
   version = "1751.21";
-  darwinVersion = if stdenv.isAarch64 then "11_0_13-osx-aarch64-b${version}" else "11_0_13-osx-x64-b${version}"; 
+  darwinVersion = if stdenv.isAarch64 then "11_0_13-osx-aarch64-b${version}" else "11_0_13-osx-x64-b${version}";
   src = fetchurl {
     url = "https://cache-redirector.jetbrains.com/intellij-jbr/jbrsdk-${darwinVersion}.tar.gz";
-    sha256 = "sha256-ZU3TEm5n3oYFp82Uo+vHEzZcwdY6thVt1l8CSbBk43o=";
+    sha256 = if stdenv.isAarch64 then "65807ed92397cd92e1381c49039af443d713874e1ec8efd6e92e370514e56861" else "654dd3126e67de8605a7cd94a3ebc713365cc1d63ab6156dd65f0249b064e37a";
   };
   patches = [];
-  
+
   unpackCmd = "mkdir jdk; pushd jdk; tar -xzf $src; popd";
   installPhase = ''
     cd ..;
     mv $sourceRoot/jbrsdk $out;
-  '';  
-  
+  '';
+
   postFixup = ''
-  '';  
+  '';
 
   meta = with lib; {
-    description = "An OpenJDK fork to better support Jetbrains's products.";
-    longDescription = ''
-      JetBrains Runtime is a runtime environment for running IntelliJ Platform
-      based products on Windows, Mac OS X, and Linux. JetBrains Runtime is
-      based on OpenJDK project with some modifications. These modifications
-      include: Subpixel Anti-Aliasing, enhanced font rendering on Linux, HiDPI
-      support, ligatures, some fixes for native crashes not presented in
-      official build, and other small enhancements.
-
-      JetBrains Runtime is not a certified build of OpenJDK. Please, use at
-      your own risk.
-    '';
-    homepage = "https://confßluence.jetbrains.com/display/JBR/JetBrains+Runtime";
-    inherit (openjdk11.meta) license platforms mainProgram;
-    maintainers = with maintainers; [ edwtjo petabyteboy ];
+    maintainers = with maintainers; [ lutzmor ];
   };
+
   passthru = oldAttrs.passthru // {
     home = "${jetbrains.jdk}/Contents/Home";
   };
