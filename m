From: "Juuso Haavisto" <juuso@mail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] refactor requiredKernelConfig to avoid null branching
Date: Sat, 20 Aug 2022 11:22:47 +0000
Message-ID: <187588.patch.7788f0361665@nixpkgs.nixlore.dev>
In-Reply-To: <187588@nixpkgs.nixlore.dev>
References: <187588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187588/commits/7788f036166543ab70f3febcdf25d1be8e1758a2
X-GitHub-Login: jhvst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Michele Guerini Rocco <rnhmjoj@users.noreply.github.com>
---
 nixos/modules/hardware/opengl.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/hardware/opengl.nix b/nixos/modules/hardware/opengl.nix
index 8c60b6bafb0e..6df522aa4431 100644
--- a/nixos/modules/hardware/opengl.nix
+++ b/nixos/modules/hardware/opengl.nix
@@ -126,9 +126,8 @@ in
   config = mkIf cfg.enable {
 
     system.requiredKernelConfig =
-      if cfg.driSupport32Bit
-      then map config.lib.kernelConfig.isYes [ "IA32_EMULATION" ]
-      else null;
+      lib.optional cfg.driSupport32Bit 
+      (config.lib.kernelConfig.isYes "IA32_EMULATION")
 
     systemd.tmpfiles.rules = [
       "L+ /run/opengl-driver - - - - ${package}"
