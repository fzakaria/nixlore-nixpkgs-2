From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] harfbuzz: disable docs if cross compiling
Date: Thu, 28 Apr 2022 22:55:17 +0000
Message-ID: <170826.patch.ab1f8c508d79@nixpkgs.nixlore.dev>
In-Reply-To: <170826@nixpkgs.nixlore.dev>
References: <170826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170826/commits/ab1f8c508d794b377b92f2657deb57fd4c20a39e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/harfbuzz/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/harfbuzz/default.nix b/pkgs/development/libraries/harfbuzz/default.nix
index b7ba05bb79b5..b94b9b590400 100644
--- a/pkgs/development/libraries/harfbuzz/default.nix
+++ b/pkgs/development/libraries/harfbuzz/default.nix
@@ -56,7 +56,7 @@ stdenv.mkDerivation {
       --replace '#pragma GCC diagnostic error   "-Wcast-align"' ""
   '';
 
-  outputs = [ "out" "dev" "devdoc" ];
+  outputs = [ "out" "dev" ] ++ lib.optionals isNativeCompilation [ "devdoc" ];
   outputBin = "dev";
 
   mesonFlags = [
@@ -71,6 +71,7 @@ stdenv.mkDerivation {
     (mesonFeatureFlag "graphite" withGraphite2)
     (mesonFeatureFlag "icu" withIcu)
     (mesonFeatureFlag "introspection" isNativeCompilation)
+    (mesonFeatureFlag "docs" isNativeCompilation)
   ];
 
   nativeBuildInputs = [
@@ -80,6 +81,7 @@ stdenv.mkDerivation {
     libintl
     pkg-config
     python3
+  ] ++ lib.optionals isNativeCompilation [
     gtk-doc
     docbook-xsl-nons
     docbook_xml_dtd_43
