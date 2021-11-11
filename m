From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] make-zfs-image: use mergeNixOSModules
Date: Thu, 11 Nov 2021 16:21:31 +0000
Message-ID: <145507.patch.c39dd3a9ae21@nixpkgs.nixlore.dev>
In-Reply-To: <145507@nixpkgs.nixlore.dev>
References: <145507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145507/commits/c39dd3a9ae21936c31bf08d0ff4742d0787a01ac
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/make-zfs-image.nix | 23 ++++++-----------------
 1 file changed, 6 insertions(+), 17 deletions(-)

diff --git a/nixos/lib/make-zfs-image.nix b/nixos/lib/make-zfs-image.nix
index 40648ca24d4d..6b3d9e1ae8da 100644
--- a/nixos/lib/make-zfs-image.nix
+++ b/nixos/lib/make-zfs-image.nix
@@ -219,23 +219,12 @@ let
       nixpkgs-fmt $out
     '';
 
-  mergedConfig =
-    if configFile == null
-    then fileSystemsCfgFile
-    else
-      pkgs.runCommand "configuration.nix" {
-        buildInputs = with pkgs; [ nixpkgs-fmt ];
-      }
-        ''
-          (
-            echo '{ imports = ['
-            printf "(%s)\n" "$(cat ${fileSystemsCfgFile})";
-            printf "(%s)\n" "$(cat ${configFile})";
-            echo ']; }'
-          ) > $out
-
-          nixpkgs-fmt $out
-        '';
+  mergedConfig = pkgs.mergeNixOSModules {
+    name = "configuration.nix";
+    moduleFiles = [
+      fileSystemsCfgFile
+    ] ++ lib.optional (configFile != null) configFile;
+  };
 
   image = (
     pkgs.vmTools.override {
