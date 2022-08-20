From: "Juuso Haavisto" <juuso@mail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] lint nixos/modules/hardware/opengl.nix
Date: Sat, 20 Aug 2022 11:22:50 +0000
Message-ID: <187588.patch.33a470b745f1@nixpkgs.nixlore.dev>
In-Reply-To: <187588@nixpkgs.nixlore.dev>
References: <187588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187588/commits/33a470b745f1949fb18ec1a5a4bfcbbcb41e0c89
X-GitHub-Login: jhvst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 nixos/modules/hardware/opengl.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/modules/hardware/opengl.nix b/nixos/modules/hardware/opengl.nix
index dc42bce19a13..76b5e58c43c6 100644
--- a/nixos/modules/hardware/opengl.nix
+++ b/nixos/modules/hardware/opengl.nix
@@ -125,9 +125,7 @@ in
 
   config = mkIf cfg.enable {
 
-    system.requiredKernelConfig =
-      lib.optional cfg.driSupport32Bit
-      (config.lib.kernelConfig.isYes "IA32_EMULATION");
+    system.requiredKernelConfig = lib.optional cfg.driSupport32Bit (config.lib.kernelConfig.isYes "IA32_EMULATION");
 
     systemd.tmpfiles.rules = [
       "L+ /run/opengl-driver - - - - ${package}"
