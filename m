From: "Phillip Cloud" <cloud@standard.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/22] nvidia-container-toolkit: pass nvidia-container-runtime into drv
Date: Sat, 09 Jan 2021 15:05:19 +0000
Message-ID: <108862.patch.8169d5c64451@nixpkgs.nixlore.dev>
In-Reply-To: <108862@nixpkgs.nixlore.dev>
References: <108862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108862/commits/8169d5c64451122b4867b5457a1d628354162fbe
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nvidia-container-toolkit/default.nix             |  8 +-------
 pkgs/top-level/all-packages.nix                      | 12 +++++++-----
 2 files changed, 8 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix b/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix
index fd6edc64a0f6..1ef9603195d0 100644
--- a/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix
+++ b/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix
@@ -3,14 +3,8 @@
 , buildGoModule
 , callPackage
 , makeWrapper
-, containerRuntimePath
-, configTemplate
+, nvidia-container-runtime
 }:
-let
-  nvidia-container-runtime = callPackage ../nvidia-container-runtime {
-    inherit containerRuntimePath configTemplate;
-  };
-in
 buildGoModule rec {
   pname = "nvidia-container-toolkit";
   version = "1.3.0";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d90cabd1f037..ff32fe785933 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15416,15 +15416,17 @@ in
   nv-codec-headers = callPackage ../development/libraries/nv-codec-headers { };
 
   mkNvidiaContainerPkg = { name, containerRuntimePath, configTemplate, additionalPaths ? [] }:
-    symlinkJoin {
+    let
+      nvidia-container-runtime = callPackage ../applications/virtualization/nvidia-container-runtime {
+        inherit containerRuntimePath configTemplate;
+      };
+    in symlinkJoin {
       name = "nvidia-containers-${name}";
       paths = [
         (callPackage ../applications/virtualization/libnvidia-container { })
-        (callPackage ../applications/virtualization/nvidia-container-runtime {
-          inherit containerRuntimePath configTemplate;
-        })
+        nvidia-container-runtime
         (callPackage ../applications/virtualization/nvidia-container-toolkit {
-          inherit containerRuntimePath configTemplate;
+          inherit nvidia-container-runtime;
         })
       ] ++ additionalPaths;
     };
