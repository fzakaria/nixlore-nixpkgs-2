From: "Henner Zeller" <h.zeller@acm.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] surelog: 1.45 -> 1.57
Date: Sun, 16 Apr 2023 02:34:01 +0000
Message-ID: <226388.patch.cac910b00e47@nixpkgs.nixlore.dev>
In-Reply-To: <226388@nixpkgs.nixlore.dev>
References: <226388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226388/commits/cac910b00e47416a52bd06ddfcc464b8935b747e
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, no vendored dependencies anymore, so we can fetch git
without submodules and use the libraries provided from
nix (flatbuffers, uhdm, gtest, antlr).
---
 .../science/logic/surelog/default.nix         | 37 ++++++++-----------
 1 file changed, 16 insertions(+), 21 deletions(-)

diff --git a/pkgs/applications/science/logic/surelog/default.nix b/pkgs/applications/science/logic/surelog/default.nix
index 00a5b13598ce..3b88ff3403e2 100644
--- a/pkgs/applications/science/logic/surelog/default.nix
+++ b/pkgs/applications/science/logic/surelog/default.nix
@@ -7,33 +7,24 @@
 , libuuid
 , openjdk
 , gperftools
+, gtest
+, uhdm
+, antlr4
 , flatbuffers
-, fetchpatch
+, capnproto
 }:
 
 stdenv.mkDerivation rec {
   pname = "surelog";
-  version = "1.45";
+  version = "1.57";
 
   src = fetchFromGitHub {
     owner = "chipsalliance";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-/SSKcEIhmWDOKN4v3djWTwZ5/nQvR8ibflzSVFDt/rM=";
-    fetchSubmodules = true;
+    hash = "sha256-Gty0OSNG5Nonyw7v2KiKP51LhiugMY7uqI6aJ6as0SQ=";
   };
 
-  # This prevents race conditions in unit tests that surface since we run
-  # ctest in parallel.
-  # This patch can be removed with the next version of surelog
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/chipsalliance/Surelog/commit/9a54efbd156becf65311a4272104810f36041fa6.patch";
-      sha256 = "sha256-rU1Z/0wlVTgnPLqTN/87n+gI1iJ+6k/+sunVVd0ulhQ=";
-      name = "parallel-test-running.patch";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -42,16 +33,25 @@ stdenv.mkDerivation rec {
       psutil
       orderedmultidict
     ]))
+    gtest
+    antlr4
   ];
 
   buildInputs = [
     libuuid
     gperftools
     flatbuffers
+    uhdm
+    capnproto
+    antlr4.runtime.cpp
   ];
 
   cmakeFlags = [
     "-DSURELOG_USE_HOST_FLATBUFFERS=On"
+    "-DSURELOG_USE_HOST_UHDM=On"
+    "-DSURELOG_USE_HOST_GTEST=On"
+    "-DSURELOG_USE_HOST_ANTLR=On"
+    "-DANTLR_JAR_LOCATION=${antlr4.jarLocation}"
   ];
 
   doCheck = true;
@@ -62,16 +62,11 @@ stdenv.mkDerivation rec {
     runHook postCheck
   '';
 
-  postInstall = ''
-    mv $out/lib/surelog/* $out/lib/
-    mv $out/lib/pkg $out/lib/surelog/
-  '';
-
   meta = {
     description = "SystemVerilog 2017 Pre-processor, Parser, Elaborator, UHDM Compiler";
     homepage = "https://github.com/chipsalliance/Surelog";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ matthuszagh ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.all;
   };
 }
