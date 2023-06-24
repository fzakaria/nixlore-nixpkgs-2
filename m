From: "Rene Hollander" <mail@renehollander.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Allow disabling of TPM related kernel modules in stage 1 systemd.
Date: Sat, 24 Jun 2023 08:21:33 +0000
Message-ID: <239532.patch.8ce34708c70f@nixpkgs.nixlore.dev>
In-Reply-To: <239532@nixpkgs.nixlore.dev>
References: <239532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239532/commits/8ce34708c70fa50e551ab7fe6023a7213b282f8d
X-GitHub-Login: ReneHollander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd/initrd.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
index 3f40a5b2dfa0..ed1770d4fcc9 100644
--- a/nixos/modules/system/boot/systemd/initrd.nix
+++ b/nixos/modules/system/boot/systemd/initrd.nix
@@ -333,6 +333,13 @@ in {
       visible = "shallow";
       description = lib.mdDoc "Definition of slice configurations.";
     };
+
+    withTpmModules = mkOption {
+      default = true;
+      type = types.bool;
+      visible = "shallow";
+      description = lib.mdDoc "withTpmModules.";
+    };
   };
 
   config = mkIf (config.boot.initrd.enable && cfg.enable) {
@@ -341,9 +348,10 @@ in {
     boot.initrd.availableKernelModules = [
       # systemd needs this for some features
       "autofs4"
+    ] ++ lib.optionals cfg.withTpmModules ([
       # systemd-cryptenroll
       "tpm-tis"
-    ] ++ lib.optional (pkgs.stdenv.hostPlatform.system != "riscv64-linux") "tpm-crb";
+    ] ++ lib.optional (pkgs.stdenv.hostPlatform.system != "riscv64-linux") "tpm-crb");
 
     boot.initrd.systemd = {
       initrdBin = [pkgs.bash pkgs.coreutils cfg.package.kmod cfg.package] ++ config.system.fsPackages;
