From: "Leandro Reina" <leandro.reina@ororatech.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pkgsNative: init
Date: Mon, 04 Sep 2023 12:44:18 +0000
Message-ID: <253261.patch.84064b67db01@nixpkgs.nixlore.dev>
In-Reply-To: <253261@nixpkgs.nixlore.dev>
References: <253261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253261/commits/84064b67db01bd007bd6f7dfce54c4fbe6d42313
X-GitHub-Login: kip93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/stage.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 1f37bbb70bda6..5dcbdcd5c4a44 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -189,6 +189,19 @@ let
                               nixpkgsFun { inherit crossSystem; })
                               lib.systems.examples;
 
+    # The logical inverse of pkgsCross, so that pkgs.pkgsCross.*.pkgsNative == pkgs,
+    # (and pkgs.pkgsNative == pkgs).
+    # This way, you can cross compile most things; but replace that one specific
+    # package that fails to be cross compiled with the native one.
+    pkgsNative = nixpkgsFun {
+      overlays = [
+        (self': super': {
+          pkgsNative = super'.pkgsNative or super';
+        })
+      ] ++ overlays;
+      localSystem = stdenv.hostPlatform; crossSystem = null;
+    };
+
     pkgsLLVM = nixpkgsFun {
       overlays = [
         (self': super': {
