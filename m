From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ebook-tools: fix cross
Date: Fri, 07 Apr 2023 07:33:25 +0000
Message-ID: <225118.patch.520e87d1e5ff@nixpkgs.nixlore.dev>
In-Reply-To: <225118@nixpkgs.nixlore.dev>
References: <225118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225118/commits/520e87d1e5ffe96189994cb3406d28d89c105244
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/ebook-tools/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/text/ebook-tools/default.nix b/pkgs/tools/text/ebook-tools/default.nix
index 5efdb69fe453..5ba1c08cf622 100644
--- a/pkgs/tools/text/ebook-tools/default.nix
+++ b/pkgs/tools/text/ebook-tools/default.nix
@@ -1,4 +1,6 @@
-{ lib, stdenv, fetchurl, cmake, pkg-config, libxml2, libzip }:
+{ lib, stdenv, fetchurl, cmake, pkg-config, libxml2, libzip
+, buildPackages
+}:
 
 stdenv.mkDerivation rec {
   pname = "ebook-tools";
@@ -12,6 +14,10 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake pkg-config ];
   buildInputs = [ libxml2 libzip ];
 
+  preConfigure = ''
+    NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE $(${buildPackages.pkg-config}/bin/${buildPackages.pkg-config.targetPrefix}pkg-config --cflags libzip)"
+  '';
+
   meta = with lib; {
     homepage = "http://ebook-tools.sourceforge.net";
     description = "Tools and library for dealing with various ebook file formats";
