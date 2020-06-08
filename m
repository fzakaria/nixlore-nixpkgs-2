From: "Corbin" <cds@corbinsimpson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] relpipe: Address review feedback.
Date: Mon, 08 Jun 2020 05:38:16 +0000
Message-ID: <89787.patch.68f762a9527b@nixpkgs.nixlore.dev>
In-Reply-To: <89787@nixpkgs.nixlore.dev>
References: <89787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89787/commits/68f762a9527b932e2e80723670a407c8468dc3c9
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/relpipe/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/text/relpipe/default.nix b/pkgs/tools/text/relpipe/default.nix
index 55d68dcdf889..e75178b5dbf3 100644
--- a/pkgs/tools/text/relpipe/default.nix
+++ b/pkgs/tools/text/relpipe/default.nix
@@ -1,7 +1,6 @@
-{ lib, stdenv, fetchhg, cmake, pkgconfig, installShellFiles, symlinkJoin,
+{ lib, stdenv, fetchhg, cmake, pkg-config, installShellFiles, symlinkJoin,
   xercesc, libxmlxx, guile_2_2, unixODBC, python36, libjack2 }:
 # Build instructions: https://relational-pipes.globalcode.info/v_0/release-v0.16.xhtml
-# Things not yet done: bash completion
 let
   mkRelPipe = { pname, hash, deps }:
     stdenv.mkDerivation rec {
@@ -15,7 +14,7 @@ let
       };
 
       buildInputs = deps;
-      nativeBuildInputs = [ cmake pkgconfig installShellFiles ];
+      nativeBuildInputs = [ cmake pkg-config installShellFiles ];
 
       cmakeFlags = [ "-DPROJECT_VERSION=${version}" ];
 
@@ -25,10 +24,10 @@ let
         fi
       '';
 
-      meta = {
-        maintainers = [ stdenv.lib.maintainers.MostAwesomeDude ];
+      meta = with lib; {
+        maintainers = [ maintainers.MostAwesomeDude ];
         homepage = https://relational-pipes.globalcode.info/;
-        license = stdenv.lib.licenses.gpl3;
+        license = licenses.gpl3;
         description = "An open data format designed for streaming structured data between two processes";
       };
     };
