From: "Matt Huszagh" <huszaghmatt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] replace stdenv.lib with lib
Date: Sat, 18 Jul 2020 18:58:04 +0000
Message-ID: <93436.patch.2a7de511255b@nixpkgs.nixlore.dev>
In-Reply-To: <93436@nixpkgs.nixlore.dev>
References: <93436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93436/commits/2a7de511255b054a4ab839677a97077f2f317fb2
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/electronics/vivado/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/electronics/vivado/default.nix b/pkgs/applications/science/electronics/vivado/default.nix
index 8de98da98745..bb972e3897f1 100644
--- a/pkgs/applications/science/electronics/vivado/default.nix
+++ b/pkgs/applications/science/electronics/vivado/default.nix
@@ -1,4 +1,5 @@
 { stdenv
+, lib
 , coreutils
 , fetchurl
 , patchelf
@@ -50,7 +51,7 @@ stdenv.mkDerivation rec {
     sha256 = "06pb4wjz76wlwhhzky9vkyi4aq6775k63c2kw3j9prqdipxqzf9j";
   };
 
-  libPath = stdenv.lib.makeLibraryPath [
+  libPath = lib.makeLibraryPath [
     stdenv.cc.cc
     ncurses5
     zlib
@@ -68,7 +69,7 @@ stdenv.mkDerivation rec {
     gtk2
   ];
 
-  meta = with stdenv.lib; {
+  meta = with lib; {
     description = "Xilinx Vivado";
     homepage = "https://www.xilinx.com/products/design-tools/vivado.html";
     license = licenses.unfree;
