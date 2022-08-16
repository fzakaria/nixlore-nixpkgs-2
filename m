From: "DarkOnion0" <darkonion0@clapot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] dockerTools: update assert rules
Date: Tue, 16 Aug 2022 14:49:17 +0000
Message-ID: <186975.patch.ceaefec53248@nixpkgs.nixlore.dev>
In-Reply-To: <186975@nixpkgs.nixlore.dev>
References: <186975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186975/commits/ceaefec532481a98419a4b7be42ac3cc1be43ae8
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/docker/default.nix | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index c3b6df3a9b0f..a3ace414aaac 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -119,12 +119,22 @@ rec {
     # These parameters are no longer needed
     , os ? null
     , arch ? null
-    , variant ? null
     }:
 
-    assert os != null -> throw "`os` parameter is no longer needed by `pullImage` function";
-    assert arch != null -> throw "`arch` parameter is no longer needed by `pullImage` function";
-    assert variant != null -> throw "`variant` parameter is no longer needed by `pullImage` function";
+
+    let
+      # This function is just here to avoid having to maintain 2 pretty big error messages that are nearly identical
+      crossCompilError = parameter:
+        ''
+          The `${parameter}` parameter formerly used in the `pullImage` function to cross compile container is now deprecated in favor of native nix cross compilation.
+          As a quick fix you may want to replace 'pkgs.dockerTools.pullImage' by 'pkgs.pkgsCross.<platform>.dockerTools.pullImage' where <platform> is a valid nixpkgs host platforms.
+          For more information, see the following links:
+            - The official nix guide about cross compilation (https://nixos.org/guides/cross-compilation.html)
+            - The `pullImage` function doc (https://nixos.org/manual/nixpkgs/stable/#ssec-pkgs-dockerTools-fetchFromRegistry)
+        '';
+    in
+      assert os != null -> throw (crossCompilError "os");
+      assert arch != null -> throw (crossCompilError "arch");
 
     runCommand name
       {
