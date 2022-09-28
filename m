From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd/oomd: mdDoc fix
Date: Wed, 28 Sep 2022 14:05:17 +0000
Message-ID: <193338.patch.d1f0a6d97265@nixpkgs.nixlore.dev>
In-Reply-To: <193338@nixpkgs.nixlore.dev>
References: <193338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193338/commits/d1f0a6d97265c72dd5148af08894f776a357957c
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd/oomd.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/system/boot/systemd/oomd.nix b/nixos/modules/system/boot/systemd/oomd.nix
index a2afc4d7ce25..fad755e278c7 100644
--- a/nixos/modules/system/boot/systemd/oomd.nix
+++ b/nixos/modules/system/boot/systemd/oomd.nix
@@ -4,20 +4,20 @@
 
 in {
   options.systemd.oomd = {
-    enable = lib.mkEnableOption "the systemd-oomd OOM killer" // { default = true; };
+    enable = lib.mkEnableOption (lib.mdDoc "the `systemd-oomd` OOM killer") // { default = true; };
 
     # Fedora enables the first and third option by default. See the 10-oomd-* files here:
     # https://src.fedoraproject.org/rpms/systemd/tree/acb90c49c42276b06375a66c73673ac351025597
-    enableRootSlice = lib.mkEnableOption "oomd on the root slice (-.slice)";
-    enableSystemSlice = lib.mkEnableOption "oomd on the system slice (system.slice)";
-    enableUserServices = lib.mkEnableOption "oomd on all user services (user@.service)";
+    enableRootSlice = lib.mkEnableOption (lib.mdDoc "oomd on the root slice (`-.slice`)");
+    enableSystemSlice = lib.mkEnableOption (lib.mdDoc "oomd on the system slice (`system.slice`)");
+    enableUserServices = lib.mkEnableOption (lib.mdDoc "oomd on all user services (`user@.service`)");
 
     extraConfig = lib.mkOption {
       type = with lib.types; attrsOf (oneOf [ str int bool ]);
       default = {};
       example = lib.literalExpression ''{ DefaultMemoryPressureDurationSec = "20s"; }'';
-      description = ''
-        Extra config options for systemd-oomd. See man oomd.conf
+      description = lib.mdDoc ''
+        Extra config options for `systemd-oomd`. See {command}`man oomd.conf`
         for available options.
       '';
     };
