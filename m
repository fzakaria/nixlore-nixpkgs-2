From: "Corbin Simpson" <cds@corbinsimpson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Apply suggestions from code review
Date: Mon, 08 Jun 2020 05:38:18 +0000
Message-ID: <89787.patch.3d33bf52fd12@nixpkgs.nixlore.dev>
In-Reply-To: <89787@nixpkgs.nixlore.dev>
References: <89787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89787/commits/3d33bf52fd123da9daa9cecb1911cc376c0d1a5b
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And do a couple fixups so that the package still builds.

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
Co-authored-by: Doron Behar <doron.behar@gmail.com>
---
 pkgs/tools/text/relpipe/default.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/text/relpipe/default.nix b/pkgs/tools/text/relpipe/default.nix
index a8e5b994d9b4..6768ed2ed22e 100644
--- a/pkgs/tools/text/relpipe/default.nix
+++ b/pkgs/tools/text/relpipe/default.nix
@@ -1,11 +1,14 @@
-{ lib, stdenv, fetchhg, cmake, pkg-config, installShellFiles, symlinkJoin,
-  xercesc, libxmlxx, guile_2_2, unixODBC, python36, libjack2 }:
+{ lib, stdenv, fetchhg, cmake, pkg-config, installShellFiles, symlinkJoin
+, xercesc, libxmlxx, guile_2_2, unixODBC, python36, libjack2 }:
+
 # Build instructions: https://relational-pipes.globalcode.info/v_0/release-v0.16.xhtml
 let
+  version = "0.17.1";
   mkRelPipe = { pname, hash, deps }:
+    let name = "relpipe-${pname}"; in
     stdenv.mkDerivation rec {
-      name = "relpipe-${pname}";
-      version = "0.17.1";
+      pname = name;
+      inherit version;
 
       src = fetchhg {
         url = "https://hg.globalcode.info/relpipe/relpipe-${pname}.cpp";
@@ -183,7 +186,7 @@ let
     deps = [ lib-cli lib-common lib-reader libjack2 ];
   };
 in symlinkJoin {
-  name = "relpipe";
+  name = "relpipe-${version}";
   paths = [
     in-fstab in-cli in-xml in-xmltable in-csv in-recfile in-filesystem in-jack
     tr-cut tr-grep tr-sed tr-awk tr-scheme tr-sql tr-python tr-validator
