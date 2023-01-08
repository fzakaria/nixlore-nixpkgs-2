From: "Tobias Bora" <tobias.bora@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] Glaxnimate: fix tester
Date: Sun, 08 Jan 2023 10:59:15 +0000
Message-ID: <209669.patch.7bb7ec1e0df1@nixpkgs.nixlore.dev>
In-Reply-To: <209669@nixpkgs.nixlore.dev>
References: <209669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209669/commits/7bb7ec1e0df1a6f16a1232bc9fb10a1f4b1d4a3b
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/glaxnimate/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/video/glaxnimate/default.nix b/pkgs/applications/video/glaxnimate/default.nix
index 7e6339813f74..c3cba5858ead 100644
--- a/pkgs/applications/video/glaxnimate/default.nix
+++ b/pkgs/applications/video/glaxnimate/default.nix
@@ -13,7 +13,9 @@
 , testers
 , qtsvg
 , qtimageformats
+# For the tests
 , glaxnimate # Call itself, for the tests
+, xvfb-run
 }:
 let
   # TODO: try to add a python library, see toPythonModule in doc/languages-frameworks/python.section.md
@@ -66,7 +68,7 @@ stdenv.mkDerivation rec {
   
   passthru.tests.version = testers.testVersion {
     package = glaxnimate;
-    command = "glaxnimate --version";
+    command = "${xvfb-run}/bin/xvfb-run glaxnimate --version";
   };
 
   meta = with lib; {
