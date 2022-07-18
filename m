From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] remove superflous $echo
Date: Mon, 18 Jul 2022 04:40:17 +0000
Message-ID: <181900.patch.ca60f43a5209@nixpkgs.nixlore.dev>
In-Reply-To: <181900@nixpkgs.nixlore.dev>
References: <181900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181900/commits/ca60f43a5209b8d8356afe308fcab97f3b0f7133
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ix/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/ix/default.nix b/pkgs/tools/misc/ix/default.nix
index 5aba9536786a..87ea0f4e5c87 100644
--- a/pkgs/tools/misc/ix/default.nix
+++ b/pkgs/tools/misc/ix/default.nix
@@ -1,4 +1,4 @@
-{ lib, resholve, fetchurl, runtimeShell, curl }:
+{ lib, resholve, fetchurl, bash, curl }:
 
 resholve.mkDerivation {
   pname = "ix";
@@ -15,15 +15,16 @@ resholve.mkDerivation {
     runHook preInstall
 
     install -Dm555 $src $out/bin/ix
+    substituteInPlace $out/bin/ix \
+      --replace '$echo ' ""
 
     runHook postInstall
   '';
 
   solutions.default = {
     scripts = [ "bin/ix" ];
-    interpreter = runtimeShell;
+    interpreter = "${lib.getBin bash}/bin/bash";
     inputs = [ curl ];
-    keep."$echo" = true;
   };
 
   meta = with lib; {
