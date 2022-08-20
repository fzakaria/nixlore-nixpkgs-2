From: "Juuso Haavisto" <juuso@mail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] prefer requiredKernelConfig
Date: Sat, 20 Aug 2022 11:22:46 +0000
Message-ID: <187588.patch.506d6614bd6e@nixpkgs.nixlore.dev>
In-Reply-To: <187588@nixpkgs.nixlore.dev>
References: <187588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187588/commits/506d6614bd6e1a5d36e8c4d0d807972706336d17
X-GitHub-Login: jhvst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/opengl.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/hardware/opengl.nix b/nixos/modules/hardware/opengl.nix
index d49ccc47b3d5..8c60b6bafb0e 100644
--- a/nixos/modules/hardware/opengl.nix
+++ b/nixos/modules/hardware/opengl.nix
@@ -125,14 +125,10 @@ in
 
   config = mkIf cfg.enable {
 
-    assertions = [
-      { assertion = cfg.driSupport32Bit -> pkgs.stdenv.isx86_64;
-        message = "Option driSupport32Bit only makes sense on a 64-bit system.";
-      }
-      { assertion = cfg.driSupport32Bit -> (with config.lib.kernelConfig; [(isEnabled "IA32_EMULATION")] or false);
-        message = "Option driSupport32Bit requires a kernel that supports 32bit emulation";
-      }
-    ];
+    system.requiredKernelConfig =
+      if cfg.driSupport32Bit
+      then map config.lib.kernelConfig.isYes [ "IA32_EMULATION" ]
+      else null;
 
     systemd.tmpfiles.rules = [
       "L+ /run/opengl-driver - - - - ${package}"
