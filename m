From: =?utf-8?q?Jan_van_Br=C3=BCgge?= <supermanitu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ociTools.buildContainer: Expose more options
Date: Thu, 03 Nov 2022 00:38:19 +0000
Message-ID: <199272.patch.20e1c0cd2352@nixpkgs.nixlore.dev>
In-Reply-To: <199272@nixpkgs.nixlore.dev>
References: <199272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199272/commits/20e1c0cd23523c7821ab897fc71725404b1f010c
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/oci-tools/default.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/oci-tools/default.nix b/pkgs/build-support/oci-tools/default.nix
index 18b238033ffd..10d1ed8ddc0b 100644
--- a/pkgs/build-support/oci-tools/default.nix
+++ b/pkgs/build-support/oci-tools/default.nix
@@ -7,6 +7,14 @@
     , os ? "linux"
     , arch ? "x86_64"
     , readonly ? false
+    , readonlyPaths ? []
+    , user ? { uid = 0; gid = 0; }
+    , capabilities ? {}
+    , namespaces ? [ "pid" "network" "mount" "ipc" "uts" ]
+    , uidMappings ? []
+    , gidMappings ? []
+    , sysctl ? {}
+    , terminal ? false
     }:
   let
     sysMounts = {
@@ -52,14 +60,14 @@
       };
 
       linux = {
-        namespaces = map (type: { inherit type; }) [ "pid" "network" "mount" "ipc" "uts" ];
+        inherit uidMappings gidMappings readonlyPaths sysctl;
+        namespaces = map (type: { inherit type; }) namespaces;
       };
 
       root = { path = "rootfs"; inherit readonly; };
 
       process = {
-        inherit args;
-        user = { uid = 0; gid = 0; };
+        inherit args capabilities user terminal;
         cwd = "/";
       };
 
