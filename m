From: "Heph" <srht@mrkeebs.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Reformatted with nixpkgs-fmt
Date: Thu, 01 Sep 2022 14:53:52 +0000
Message-ID: <189282.patch.6bb5cd84fc43@nixpkgs.nixlore.dev>
In-Reply-To: <189282@nixpkgs.nixlore.dev>
References: <189282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189282/commits/6bb5cd84fc43c9c12f0544dbcc763e74dea4ee6b
X-GitHub-Login: heph2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/bind.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
index 2ba230f96dc9..607470271390 100644
--- a/nixos/modules/services/networking/bind.nix
+++ b/nixos/modules/services/networking/bind.nix
@@ -145,16 +145,16 @@ in
       };
 
       keyFiles = mkOption {
-	      default = [ ];
-	      type = types.listOf types.path;
-	      description = lib.mdDoc ''
+        default = [ ];
+        type = types.listOf types.path;
+        description = lib.mdDoc ''
           A list of files containing additional configuration
           to be included using the include directive. This option
           allows to include configuration like TSIG keys without
           exposing them to the nix store readable to any process.
           Note that using this option will also disable configuration
           checks at build time.
-	      '';
+        '';
       };
 
       forwarders = mkOption {
@@ -168,7 +168,7 @@ in
 
       forward = mkOption {
         default = "first";
-        type = types.enum ["first" "only"];
+        type = types.enum [ "first" "only" ];
         description = lib.mdDoc ''
           Whether to forward 'first' (try forwarding but lookup directly if forwarding fails) or 'only'.
         '';
@@ -257,7 +257,7 @@ in
         description = "BIND daemon user";
         isSystemUser = true;
       };
-    users.groups.${bindUser} = {};
+    users.groups.${bindUser} = { };
 
     systemd.services.bind = {
       description = "BIND Domain Name Server";
