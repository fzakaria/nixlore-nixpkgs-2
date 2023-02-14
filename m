From: "Jade" <jade@witchof.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/bluetooth: add option to enable experimental interfaces
Date: Tue, 14 Feb 2023 02:59:06 +0000
Message-ID: <216256.patch.183a93d77ec7@nixpkgs.nixlore.dev>
In-Reply-To: <216256@nixpkgs.nixlore.dev>
References: <216256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216256/commits/183a93d77ec7f517a622ac3c04bf774894786f53
X-GitHub-Login: witchof0x20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/bluetooth.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/bluetooth.nix b/nixos/modules/services/hardware/bluetooth.nix
index 2a58be51bb02..75fd1a3d59f3 100644
--- a/nixos/modules/services/hardware/bluetooth.nix
+++ b/nixos/modules/services/hardware/bluetooth.nix
@@ -40,6 +40,8 @@ in
 
       hsphfpd.enable = mkEnableOption (lib.mdDoc "support for hsphfpd[-prototype] implementation");
 
+      experimental.enable = mkEnableOption (lib.mdDoc "support for experimental interfaces");
+
       powerOnBoot = mkOption {
         type = types.bool;
         default = true;
@@ -123,7 +125,9 @@ in
           # if/when the bluez derivation is changed.
           args = [ "-f" "/etc/bluetooth/main.conf" ]
             ++ optional hasDisabledPlugins
-            "--noplugin=${concatStringsSep "," cfg.disabledPlugins}";
+            "--noplugin=${concatStringsSep "," cfg.disabledPlugins}"
+            ++ optional cfg.experimental.enable
+            "-E";
         in
         {
           wantedBy = [ "bluetooth.target" ];
