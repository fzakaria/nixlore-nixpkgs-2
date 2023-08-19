From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/27] top-level/stage.nix: add pkgsOn
Date: Sat, 19 Aug 2023 01:19:29 +0000
Message-ID: <250073.patch.2a7867dec717@nixpkgs.nixlore.dev>
In-Reply-To: <250073@nixpkgs.nixlore.dev>
References: <250073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250073/commits/2a7867dec71777bef6d38e97ddbd1eb2f4d2609c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds `pkgs.pkgsOn`, which serves the same purpose as
`pkgs.pkgsCross`, except that *it does not rely on a
pre-approved/blessed list of acceptable platforms*
(i.e. `lib.systems.examples`).

This is intended to replace `pkgs.pkgsCross` so that
`lib.systems.examples` can be deprecated.
---
 pkgs/top-level/stage.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 3886ae04e492..ea705343c036 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -182,6 +182,20 @@ let
                               nixpkgsFun { inherit crossSystem; })
                               lib.systems.examples;
 
+    pkgsOn =
+      (lib.flip lib.mapAttrs) lib.systems.parse.cpuTypes (cpu: _:
+        (lib.flip lib.mapAttrs) lib.systems.parse.vendors (vendor: _:
+          (lib.flip lib.mapAttrs) lib.systems.parse.kernels (kernel: _:
+            (lib.flip lib.mapAttrs) lib.systems.parse.abis (abi: _:
+              nixpkgsFun {
+                crossSystem = {
+                  parsed = lib.systems.parse.mkSystemFromSkeleton {
+                    inherit cpu vendor kernel abi;
+                  };
+                };
+              }
+            ))));
+
     pkgsLLVM = nixpkgsFun {
       overlays = [
         (self': super': {
