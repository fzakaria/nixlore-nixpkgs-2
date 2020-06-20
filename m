From: "Yegor Timoshenko" <yegortimoshenko@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] cpu/intel: early KMS
Date: Sat, 20 Jun 2020 11:12:05 +0000
Message-ID: <91160.patch.2526dcbe61bf@nixpkgs.nixlore.dev>
In-Reply-To: <91160@nixpkgs.nixlore.dev>
References: <91160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91160/commits/2526dcbe61bf856c9dc5e3c97e43aa2f7ae41378
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 common/cpu/intel/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/common/cpu/intel/default.nix b/common/cpu/intel/default.nix
index 78c824e70e9d..05b8c0275224 100644
--- a/common/cpu/intel/default.nix
+++ b/common/cpu/intel/default.nix
@@ -1,6 +1,8 @@
 { lib, pkgs, ... }:
 
 {
+  boot.initrd.kernelModules = [ "i915" ];
+
   hardware.cpu.intel.updateMicrocode = lib.mkDefault true;
   
   hardware.opengl.extraPackages = with pkgs; [
