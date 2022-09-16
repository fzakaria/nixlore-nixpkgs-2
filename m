From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/38] nixos/testing/meta.nix: Add options, some optional
Date: Fri, 16 Sep 2022 18:44:57 +0000
Message-ID: <191540.patch.0af6e6b0e5c3@nixpkgs.nixlore.dev>
In-Reply-To: <191540@nixpkgs.nixlore.dev>
References: <191540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191540/commits/0af6e6b0e5c3919190c0eca0b42dc10cab82458f
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/testing/meta.nix | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/nixos/lib/testing/meta.nix b/nixos/lib/testing/meta.nix
index 1312d6a986ec..07ab27b11f8f 100644
--- a/nixos/lib/testing/meta.nix
+++ b/nixos/lib/testing/meta.nix
@@ -4,9 +4,25 @@ let
 in
 {
   options = {
-    meta.maintainers = lib.mkOption {
-      type = types.listOf types.raw;
-      default = [];
+    meta = lib.mkOption {
+      apply = lib.filterAttrs (k: v: v != null);
+      type = types.submodule {
+        options = {
+          maintainers = lib.mkOption {
+            type = types.listOf types.raw;
+            default = [];
+          };
+          timeout = lib.mkOption {
+            type = types.nullOr types.int;
+            default = null;
+          };
+          broken = lib.mkOption {
+            type = types.bool;
+            default = false;
+          };
+        };
+      };
+      default = {};
     };
   };
 }
