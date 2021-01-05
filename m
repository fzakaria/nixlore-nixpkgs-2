From: "Nima" <nmv@fb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zchunk: 1.1.8 -> 1.1.9
Date: Tue, 05 Jan 2021 01:22:31 +0000
Message-ID: <108441.patch.a875f0456acc@nixpkgs.nixlore.dev>
In-Reply-To: <108441@nixpkgs.nixlore.dev>
References: <108441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108441/commits/a875f0456acc78959217036a7d1be30bb90d369e
X-GitHub-Login: nima2007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to the newest release 1.1.9 and remove the patch that was previously needed to get it to compile on darwin.
---
 pkgs/development/libraries/zchunk/default.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/libraries/zchunk/default.nix b/pkgs/development/libraries/zchunk/default.nix
index a0cb85ed71ab..a30d8e95d42e 100644
--- a/pkgs/development/libraries/zchunk/default.nix
+++ b/pkgs/development/libraries/zchunk/default.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation rec {
   pname = "zchunk";
-  version = "1.1.8";
+  version = "1.1.9";
 
   outputs = [ "out" "lib" "dev" ];
 
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
     owner = "zchunk";
     repo = pname;
     rev = version;
-    sha256 = "0q1jafxh5nqgn2w5ciljkh8h46xma0qia8a5rj9m0pxixcacqj6q";
+    sha256 = "147h2v6fg3alcqgn4ksls4xyh8nn2xjpyy36wj8mwbm3lfvcga9j";
   };
 
   nativeBuildInputs = [
@@ -33,16 +33,6 @@ stdenv.mkDerivation rec {
     curl
   ] ++ stdenv.lib.optional stdenv.isDarwin argp-standalone;
 
-  # Darwin needs a patch for argp-standalone usage and differing endian.h location on macOS
-  # https://github.com/zchunk/zchunk/pull/35
-  patches = [
-  (fetchpatch {
-    name = "darwin-support.patch";
-    url = "https://github.com/zchunk/zchunk/commit/f7db2ac0a95028a7f82ecb89862426bf53a69232.patch";
-    sha256 = "0cm84gyii4ly6nsmagk15g9kbfa13rw395nqk3fdcwm0dpixlkh4";
-  })
-];
-
   meta = with stdenv.lib; {
     description = "File format designed for highly efficient deltas while maintaining good compression";
     homepage = "https://github.com/zchunk/zchunk";
