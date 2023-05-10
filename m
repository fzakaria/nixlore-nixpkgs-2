From: "Travis A. Everett" <travis.a.everett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] doxygen: add output for examples
Date: Wed, 10 May 2023 07:14:37 +0000
Message-ID: <231026.patch.e5c113e3e790@nixpkgs.nixlore.dev>
In-Reply-To: <231026@nixpkgs.nixlore.dev>
References: <231026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231026/commits/e5c113e3e79047f1f60a551cbf28c2ca85853a05
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/documentation/doxygen/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/tools/documentation/doxygen/default.nix b/pkgs/development/tools/documentation/doxygen/default.nix
index 2790c3341754..29f4fcfd4ae8 100644
--- a/pkgs/development/tools/documentation/doxygen/default.nix
+++ b/pkgs/development/tools/documentation/doxygen/default.nix
@@ -41,6 +41,12 @@ stdenv.mkDerivation rec {
   env.NIX_CFLAGS_COMPILE =
     lib.optionalString stdenv.isDarwin "-mmacosx-version-min=10.9";
 
+  # put examples in an output so people/tools can test against them
+  outputs = [ "out" "examples" ];
+  postInstall = ''
+    cp -r ../examples $examples
+  '';
+
   meta = {
     license = lib.licenses.gpl2Plus;
     homepage = "https://www.doxygen.nl/";
