From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] djvulibre: add some key reverse dependencies to passthru.tests
Date: Thu, 03 Aug 2023 23:15:39 +0000
Message-ID: <247045.patch.fd76ac4b796c@nixpkgs.nixlore.dev>
In-Reply-To: <247045@nixpkgs.nixlore.dev>
References: <247045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247045/commits/fd76ac4b796cc4ac71b9861086eb3ce5c5c4aa68
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/djvulibre/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/applications/misc/djvulibre/default.nix b/pkgs/applications/misc/djvulibre/default.nix
index ad85c9c79d1d..7a2ad667e7ba 100644
--- a/pkgs/applications/misc/djvulibre/default.nix
+++ b/pkgs/applications/misc/djvulibre/default.nix
@@ -5,6 +5,11 @@
 , librsvg
 , libiconv
 , bash
+
+# for passthru.tests
+, imagemagick
+, okular
+, evince
 }:
 
 stdenv.mkDerivation rec {
@@ -32,6 +37,11 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  passthru.tests = {
+    inherit evince okular;
+    imagemagick = imagemagick.override { djvulibreSupport = true; };
+  };
+
   meta = with lib; {
     description = "The big set of CLI tools to make/modify/optimize/show/export DJVU files";
     homepage = "https://djvu.sourceforge.net";
