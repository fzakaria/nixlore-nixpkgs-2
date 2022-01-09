From: "Robert T. McGibbon" <rmcgibbo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cbc: enable threads and switch to openblas
Date: Sun, 09 Jan 2022 16:44:19 +0000
Message-ID: <154160.patch.0a12658e1377@nixpkgs.nixlore.dev>
In-Reply-To: <154160@nixpkgs.nixlore.dev>
References: <154160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154160/commits/0a12658e1377515414e1f0c93360eba78df5bb86
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/science/math/cbc/default.nix | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/math/cbc/default.nix b/pkgs/applications/science/math/cbc/default.nix
index 1909e4bb1d04..33309ad6df6e 100644
--- a/pkgs/applications/science/math/cbc/default.nix
+++ b/pkgs/applications/science/math/cbc/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, zlib, bzip2 }:
+{ lib, stdenv, fetchurl, zlib, bzip2, openblas }:
 
 stdenv.mkDerivation rec {
   pname = "cbc";
@@ -13,13 +13,26 @@ stdenv.mkDerivation rec {
   };
 
   # or-tools has a hard dependency on Cbc static libraries, so we build both
-  configureFlags = [ "-C" "--enable-static" ];
+  configureFlags = [
+    "-C"
+    "--enable-static"
+    "--enable-cbc-parallel"
+  ];
+
+  CXXFLAGS = ["-DCLP_USE_OPENBLAS=1"];
+  LDFLAGS = ["-lopenblas"];
 
   enableParallelBuilding = true;
 
   hardeningDisable = [ "format" ];
 
-  buildInputs = [ zlib bzip2 ];
+  propagatedBuildInputs = [ zlib bzip2 openblas ];
+
+  postInstall = ''
+    substituteInPlace $out/lib/pkgconfig/coinutils.pc --replace \
+      'Requires: ' \
+      'Requires: openblas'
+  '';
 
   # FIXME: move share/coin/Data to a separate output?
 
