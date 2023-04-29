From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rinutils: update meta
Date: Sat, 29 Apr 2023 23:50:36 +0000
Message-ID: <229019.patch.0e0cae101f92@nixpkgs.nixlore.dev>
In-Reply-To: <229019@nixpkgs.nixlore.dev>
References: <229019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229019/commits/0e0cae101f92fee87406f0da6cb595a3d0558487
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/rinutils/default.nix            | 22 ++++++++++++-------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/rinutils/default.nix b/pkgs/development/libraries/rinutils/default.nix
index 19cbb4936fe3..ccc4df86ecd1 100644
--- a/pkgs/development/libraries/rinutils/default.nix
+++ b/pkgs/development/libraries/rinutils/default.nix
@@ -1,17 +1,14 @@
-{
-  stdenv, lib, fetchurl,
-  cmake, perl,
+{ stdenv
+, lib
+, fetchurl
+, cmake
+, perl
 }:
 
 stdenv.mkDerivation rec {
   pname = "rinutils";
   version = "0.10.2";
 
-  meta = with lib; {
-    homepage = "https://github.com/shlomif/rinutils";
-    license = licenses.mit;
-  };
-
   src = fetchurl {
     url = "https://github.com/shlomif/${pname}/releases/download/${version}/${pname}-${version}.tar.xz";
     sha256 = "sha256-2H/hGZcit/qb1QjhNTg/8HiPvX1lXL75dXwjIS+MIXs=";
@@ -25,4 +22,13 @@ stdenv.mkDerivation rec {
     substituteInPlace librinutils.pc.in \
       --replace '$'{exec_prefix}/@RINUTILS_INSTALL_MYLIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@
   '';
+
+  meta = with lib; {
+    description = "C11 / gnu11 utilities C library by Shlomi Fish / Rindolf";
+    homepage = "https://github.com/shlomif/rinutils";
+    changelog = "https://github.com/shlomif/rinutils/raw/${version}/NEWS.asciidoc";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ];
+    platforms = platforms.all;
+  };
 }
