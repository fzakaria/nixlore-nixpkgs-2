From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hardware/ipu6: Improve the enable description
Date: Mon, 10 Apr 2023 16:29:32 +0000
Message-ID: <225598.patch.19fa5ab1e65d@nixpkgs.nixlore.dev>
In-Reply-To: <225598@nixpkgs.nixlore.dev>
References: <225598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225598/commits/19fa5ab1e65d11d1a53fa9b66a8508d5be9b1edc
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module is doing much more than just enabling the ipu6 kernel
module, so extending the enable options scope to support for these
camera modules seems a better fit.
---
 nixos/modules/hardware/video/webcam/ipu6.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/video/webcam/ipu6.nix b/nixos/modules/hardware/video/webcam/ipu6.nix
index 8a9b88f9e550..fce78cda34c7 100644
--- a/nixos/modules/hardware/video/webcam/ipu6.nix
+++ b/nixos/modules/hardware/video/webcam/ipu6.nix
@@ -10,7 +10,7 @@ in
 
   options.hardware.ipu6 = {
 
-    enable = mkEnableOption (lib.mdDoc "ipu6 kernel module");
+    enable = mkEnableOption (lib.mdDoc "support for Intel IPU6/MIPI cameras");
 
     platform = mkOption {
       type = types.enum [ "ipu6" "ipu6ep" ];
