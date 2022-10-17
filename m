From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ocamlPackage.zed: 3.1.0 -> 3.2.0
Date: Mon, 17 Oct 2022 07:16:47 +0000
Message-ID: <196362.patch.8a355fc932ec@nixpkgs.nixlore.dev>
In-Reply-To: <196362@nixpkgs.nixlore.dev>
References: <196362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196362/commits/8a355fc932ecec8b205b3c7be3d97f3484fac087
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/ocaml-modules/zed/default.nix | 28 +++++++++++++++----
 1 file changed, 22 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/ocaml-modules/zed/default.nix b/pkgs/development/ocaml-modules/zed/default.nix
index a7889523bcca..db9efd22749f 100644
--- a/pkgs/development/ocaml-modules/zed/default.nix
+++ b/pkgs/development/ocaml-modules/zed/default.nix
@@ -1,20 +1,36 @@
-{ lib, buildDunePackage, fetchFromGitHub, camomile, react, charInfo_width }:
+{ lib, buildDunePackage, fetchFromGitHub, ocaml, react, charInfo_width, result, uchar, uutf, uucp, uuseg }:
+
+let
+  switch =
+    if lib.versionAtLeast ocaml.version "4.08"
+    then
+      {
+        version = "3.2.0";
+        sha256 = "sha256-6yKHE30nVFXo8hGdCx+GO4VYYGbi802aMdN2XuYMJ7w=";
+        duneVersion = "3";
+        propagatedBuildInputs = [ react result uchar uutf uucp uuseg ];
+      }
+    else
+      {
+        version = "3.1.0";
+        sha256 = "04vr1a94imsghm98iigc35rhifsz0rh3qz2qm0wam2wvp6vmrx0p";
+        duneVersion = "2";
+        propagatedBuildInputs = [ charInfo_width react ];
+      };
+in
 
 buildDunePackage rec {
   pname = "zed";
-  version = "3.1.0";
 
-  useDune2 = true;
+  inherit (switch) version duneVersion propagatedBuildInputs;
 
   src = fetchFromGitHub {
     owner = "ocaml-community";
     repo = pname;
     rev = version;
-    sha256 = "04vr1a94imsghm98iigc35rhifsz0rh3qz2qm0wam2wvp6vmrx0p";
+    sha256 = switch.sha256;
   };
 
-  propagatedBuildInputs = [ charInfo_width react ];
-
   meta = {
     description = "Abstract engine for text edition in OCaml";
     longDescription = ''
