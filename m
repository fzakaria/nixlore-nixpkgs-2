From: "Edmund Wu" <22758444+eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nvidiaEnabled -> hasNvidiaVideoDriver
Date: Sun, 13 Aug 2023 00:20:18 +0000
Message-ID: <248801.patch.a867f43f7a09@nixpkgs.nixlore.dev>
In-Reply-To: <248801@nixpkgs.nixlore.dev>
References: <248801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248801/commits/a867f43f7a095e00aa0f52d3a5f4e5c3d8fbe8ab
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/video/nvidia.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index 8a3ea56f96ea..116f291e27a4 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -5,7 +5,7 @@
   ...
 }:
 let
-  nvidiaEnabled = lib.elem "nvidia" config.services.xserver.videoDrivers;
+  hasNvidiaVideoDriver = lib.elem "nvidia" config.services.xserver.videoDrivers;
   nvidia_x11 = cfg.package;
 
   cfg = config.hardware.nvidia;
@@ -325,7 +325,7 @@ in
       (lib.mkIf cfg.enabled {
         assertions = [
           {
-            assertion = !(nvidiaEnabled && cfg.datacenter.enable);
+            assertion = !(hasNvidiaVideoDriver && cfg.datacenter.enable);
             message = "You cannot configure both X11 and Data Center drivers at the same time.";
           }
           {
@@ -371,7 +371,7 @@ in
       })
 
       # X11
-      (lib.mkIf nvidiaEnabled {
+      (lib.mkIf hasNvidiaVideoDriver {
         assertions = [
           {
             assertion = primeEnabled -> pCfg.intelBusId == "" || pCfg.amdgpuBusId == "";
