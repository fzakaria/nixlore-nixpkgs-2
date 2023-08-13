From: "Edmund Wu" <22758444+eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] ...
Date: Sun, 13 Aug 2023 00:20:21 +0000
Message-ID: <248801.patch.954986ceaca0@nixpkgs.nixlore.dev>
In-Reply-To: <248801@nixpkgs.nixlore.dev>
References: <248801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248801/commits/954986ceaca026f037cf1356998d0ba7d8b181a6
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/hardware/nvidia-container-toolkit/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
index 8b5c5c95b12e..f88789908851 100644
--- a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
+++ b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
@@ -96,10 +96,9 @@
 
   config = lib.mkIf config.hardware.nvidia-container-toolkit.enable {
     assertions = [
-      {
-        assertion =
-          config.hardware.nvidia.datacenter.enable || lib.elem "nvidia" config.services.xserver.videoDrivers;
-        message = ''`nvidia-container-toolkit` requires nvidia datacenter or desktop drivers: set `hardware.nvidia.datacenter.enable` or add "nvidia" to `services.xserver.videoDrivers`'';
+      { 
+        assertion = config.hardware.nvidia.enable;
+        message = ''`nvidia-container-toolkit` requires nvidia drivers to be present'';
       }
     ];
 
