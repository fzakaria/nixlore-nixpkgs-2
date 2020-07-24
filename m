From: "Daniel Olsen" <daniel.olsen99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] Improve module and package 2020-07-27
Date: Fri, 24 Jul 2020 16:25:50 +0000
Message-ID: <93777.patch.bfd7f072dc51@nixpkgs.nixlore.dev>
In-Reply-To: <93777@nixpkgs.nixlore.dev>
References: <93777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93777/commits/bfd7f072dc51424147d6e4e562be11c201e2ca52
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/matrix-corporal.nix | 12 ++++++++----
 pkgs/servers/matrix-corporal/default.nix        |  2 +-
 2 files changed, 9 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/misc/matrix-corporal.nix b/nixos/modules/services/misc/matrix-corporal.nix
index 1d42a111ca26..e4bb3b74d68a 100644
--- a/nixos/modules/services/misc/matrix-corporal.nix
+++ b/nixos/modules/services/misc/matrix-corporal.nix
@@ -1,10 +1,14 @@
 { lib, pkgs, config, ... }:
 let
   cfg = config.services.matrix-corporal;
+  matrix-corporal-config = pkgs.writeTextFile {
+    name = "matrix-corporal-config.json";
+    text = lib.generators.toJSON {} cfg.settings;
+  };
 in
 {
   options.services.matrix-corporal = {
-    enable = lib.mkEnableOption "Enable matrix-corporal";
+    enable = lib.mkEnableOption "matrix-corporal";
 
     package = lib.mkOption {
       type = lib.types.package;
@@ -12,6 +16,7 @@ in
     };
 
     settings = lib.mkOption {
+      type = lib.types.attrs;
       default = {};
       description = ''
         Configuration for matrix-corporal, see <link xlink:href="https://github.com/devture/matrix-corporal/blob/master/docs/configuration.md"/>
@@ -24,9 +29,8 @@ in
     systemd.services.matrix-corporal = {
       wantedBy = [ "multi-user.target" ];
       serviceConfig = {
-        Type = "simple";
-        DynamicUser="yes";
-        ExecStart = "${cfg.package}/bin/matrix-corporal -c ${pkgs.writeTextFile {name = "matrix-corporal-config.json"; text = lib.generators.toJSON {} cfg.settings;}}";
+        DynamicUser = true;
+        ExecStart = "${cfg.package}/bin/matrix-corporal -c ${matrix-corporal-config}}";
       };
     };
   };
diff --git a/pkgs/servers/matrix-corporal/default.nix b/pkgs/servers/matrix-corporal/default.nix
index a58494c4d20c..81a0faa8ab3b 100644
--- a/pkgs/servers/matrix-corporal/default.nix
+++ b/pkgs/servers/matrix-corporal/default.nix
@@ -16,7 +16,7 @@ buildGoModule {
   meta = with lib; {
     homepage = "https://github.com/devture/matrix-corporal";
     description = "Reconciliator and gateway for a managed Matrix server";
-    maintainers = [ teams.matrix.members ];
+    maintainers = [ dandellion ];
     license = licenses.agpl3;
   };
 }
