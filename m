From: "Noah Fontes" <noah@noahfontes.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] jam: fix cross compilation
Date: Fri, 02 Sep 2022 16:36:50 +0000
Message-ID: <189487.patch.6f8378e6fa60@nixpkgs.nixlore.dev>
In-Reply-To: <189487@nixpkgs.nixlore.dev>
References: <189487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189487/commits/6f8378e6fa60209c733703dd25365687217d2581
X-GitHub-Login: impl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change makes sure that the cross-compiler target prefix gets passed
to both the Makefile (for bootstrapping) and Jamfile (for the
second-phase build).
---
 .../tools/build-managers/jam/default.nix            | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/tools/build-managers/jam/default.nix b/pkgs/development/tools/build-managers/jam/default.nix
index c4d73785db49..4d8f82d1a337 100644
--- a/pkgs/development/tools/build-managers/jam/default.nix
+++ b/pkgs/development/tools/build-managers/jam/default.nix
@@ -11,17 +11,12 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ bison ];
 
+  # Jambase expects ar to have flags.
   preConfigure = ''
-    unset AR
+    export AR="$AR rc"
   '';
 
-  buildPhase = ''
-    runHook preBuild
-
-    make jam0
-
-    runHook postBuild
-  '';
+  makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
 
   installPhase = ''
     runHook preInstall
@@ -39,7 +34,7 @@ stdenv.mkDerivation rec {
     homepage = "https://www.perforce.com/resources/documentation/jam";
     license = licenses.free;
     description = "Just Another Make";
-    maintainers = with maintainers; [ orivej ];
+    maintainers = with maintainers; [ impl orivej ];
     platforms = platforms.unix;
   };
 }
