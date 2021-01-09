From: "Phillip Cloud" <cloud@standard.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/22] nvidia-docker/nvidia-podman: inherit name directly
Date: Sat, 09 Jan 2021 15:05:24 +0000
Message-ID: <108862.patch.caf2a8d9eaa6@nixpkgs.nixlore.dev>
In-Reply-To: <108862@nixpkgs.nixlore.dev>
References: <108862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108862/commits/caf2a8d9eaa653a9989e14629198c515ba398ea9
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ff32fe785933..b0146c934a91 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15421,7 +15421,7 @@ in
         inherit containerRuntimePath configTemplate;
       };
     in symlinkJoin {
-      name = "nvidia-containers-${name}";
+      inherit name;
       paths = [
         (callPackage ../applications/virtualization/libnvidia-container { })
         nvidia-container-runtime
@@ -15432,14 +15432,14 @@ in
     };
 
   nvidia-docker = mkNvidiaContainerPkg {
-    name = "docker";
+    name = "nvidia-docker";
     containerRuntimePath = "${docker}/libexec/docker/runc";
     configTemplate = ../applications/virtualization/nvidia-docker/config.toml;
     additionalPaths = [ (callPackage ../applications/virtualization/nvidia-docker { }) ];
   };
 
   nvidia-podman = mkNvidiaContainerPkg {
-    name = "podman";
+    name = "nvidia-podman";
     containerRuntimePath = "${runc}/bin/runc";
     configTemplate = ../applications/virtualization/nvidia-podman/config.toml;
   };
