From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/57] nixos/testing/meta.nix: Add options, some optional
Date: Mon, 04 Jul 2022 02:13:23 +0000
Message-ID: <180071.patch.8f0365871337@nixpkgs.nixlore.dev>
In-Reply-To: <180071@nixpkgs.nixlore.dev>
References: <180071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180071/commits/8f03658713371a7f897ed7d9586fbcbae4be9125
X-GitHub-Login: andrew-hoff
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
