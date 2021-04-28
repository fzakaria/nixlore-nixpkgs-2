From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] virtualisation.lxc: split meta and root
Date: Wed, 28 Apr 2021 02:26:26 +0000
Message-ID: <120965.patch.1c7a7f198c31@nixpkgs.nixlore.dev>
In-Reply-To: <120965@nixpkgs.nixlore.dev>
References: <120965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120965/commits/1c7a7f198c319dbc1b67c6ad0124b9c6c5f34cd4
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/virtualisation/lxc-container.nix  | 27 +++++++++++--------
 1 file changed, 16 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/virtualisation/lxc-container.nix b/nixos/modules/virtualisation/lxc-container.nix
index 2b45ddbc16a6..9cc5c829e122 100644
--- a/nixos/modules/virtualisation/lxc-container.nix
+++ b/nixos/modules/virtualisation/lxc-container.nix
@@ -67,16 +67,7 @@ in
   };
 
   config = {
-    system.build.tarball = mkForce (pkgs.callPackage ../../lib/make-system-tarball.nix {
-      extraArgs = "--owner=0";
-
-      storeContents = [
-        {
-          object = config.system.build.toplevel;
-          symlink = "none";
-        }
-      ];
-
+    system.build.metadata = pkgs.callPackage ../../lib/make-system-tarball.nix {
       contents = [
         {
           source = toYAML "metadata.yaml" {
@@ -91,11 +82,25 @@ in
           };
           target = "/metadata.yaml";
         }
+      ] ++ templates.files;
+    };
+
+    system.build.tarball = mkForce (pkgs.callPackage ../../lib/make-system-tarball.nix {
+      extraArgs = "--owner=0";
+
+      storeContents = [
+        {
+          object = config.system.build.toplevel;
+          symlink = "none";
+        }
+      ];
+
+      contents = [
         {
           source = config.system.build.toplevel + "/init";
           target = "/sbin/init";
         }
-      ] ++ templates.files;
+      ];
 
       extraCommands = "mkdir -p proc sys dev";
     });
