From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tarlz: 0.22 -> 0.23
Date: Sun, 25 Sep 2022 23:57:20 +0000
Message-ID: <192973.patch.498e91576a5b@nixpkgs.nixlore.dev>
In-Reply-To: <192973@nixpkgs.nixlore.dev>
References: <192973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192973/commits/498e91576a5b0972200e092cfdbba0653868a61d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/archivers/tarlz/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/archivers/tarlz/default.nix b/pkgs/tools/archivers/tarlz/default.nix
index 7f41a05a9a88..d375e4b37459 100644
--- a/pkgs/tools/archivers/tarlz/default.nix
+++ b/pkgs/tools/archivers/tarlz/default.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation rec {
   pname = "tarlz";
-  version = "0.22";
+  version = "0.23";
   outputs = [ "out" "man" "info" ];
 
   nativeBuildInputs = [ lzip texinfo ];
@@ -10,13 +10,19 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://savannah/lzip/${pname}/${pname}-${version}.tar.lz";
-    sha256 = "sha256-/M9yJvoktV0ybKsT926jSb7ERsWo33GkbTQwmaBQkdw=";
+    sha256 = "3cefb4f889da25094f593b43a91fd3aaba33a02053a51fb092e9b5e8adb660a3";
+    # upstream publishes digests in hex
   };
 
   enableParallelBuilding = true;
   makeFlags = [ "CXX:=$(CXX)" ];
   doCheck = !stdenv.isDarwin;
 
+  preCheck = ''
+    substituteInPlace testsuite/check.sh \
+      --replace '1969-12-31T23:59:59' '''
+  ''; # do not use this date as a mtime with this package, this is your only warning
+
   meta = with lib; {
     homepage = "https://www.nongnu.org/lzip/${pname}.html";
     description =
