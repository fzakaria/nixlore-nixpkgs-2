From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/17] bootspec: implement nixos-install-bootloader
Date: Wed, 23 Nov 2022 10:58:30 +0000
Message-ID: <202498.patch.3da64563a6af@nixpkgs.nixlore.dev>
In-Reply-To: <202498@nixpkgs.nixlore.dev>
References: <202498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202498/commits/3da64563a6af4610ea385e553f2df631eb85e8fd
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../system/boot/loader/external/external.nix  | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/external/external.nix b/nixos/modules/system/boot/loader/external/external.nix
index 86f4eaaeba46..b384c9b67b62 100644
--- a/nixos/modules/system/boot/loader/external/external.nix
+++ b/nixos/modules/system/boot/loader/external/external.nix
@@ -4,6 +4,19 @@ with lib;
 
 let
   cfg = config.boot.loader.external;
+  nib = pkgs.writeShellScriptBin "nixos-install-bootloader" "nixos-install-bootloader" ''
+    ${if cfg.passBootspec then
+    ''
+      echo "Passing bootspec to bootloader installer"
+      ${cfg.installHook} $out/bootspec/boot.v1.json
+    ''
+    else
+    ''
+      echo "Passing top-level to bootloader install"
+      ${cfg.installHook} $out
+    ''
+    }
+  '';
 in
 {
   meta = {
@@ -16,6 +29,8 @@ in
   options.boot.loader.external = {
     enable = mkEnableOption "use an external tool to install your bootloader";
 
+    passBootspec = mkEnableOption "pass bootspec to your bootloader installHook, otherwise the top-level";
+
     installHook = mkOption {
       type = with types; path;
       description = ''
@@ -27,12 +42,14 @@ in
   };
 
   config = mkIf cfg.enable {
+    environment.systemPackages = [ nib ];
+
     boot.loader = {
       grub.enable = mkDefault false;
       systemd-boot.enable = mkDefault false;
       supportsInitrdSecrets = false;
     };
 
-    system.build.installBootLoader = cfg.installHook;
+    system.build.installBootLoader = "${nib}/bin/nixos-install-bootloader";
   };
 }
