From: "Guanpeng Xu" <herberteuler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/modules/flake/source-info: improve example and description
Date: Fri, 01 Jul 2022 04:51:14 +0000
Message-ID: <179772.patch.a2ec1c5fca5f@nixpkgs.nixlore.dev>
In-Reply-To: <179772@nixpkgs.nixlore.dev>
References: <179772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179772/commits/a2ec1c5fca5f131a26411dd0c18a59fcda3bc974
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/flake/source-info.nix | 24 ++++++++++++++++++------
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/flake/source-info.nix b/nixos/modules/flake/source-info.nix
index c963fc3627de..3f0e0f4f9074 100644
--- a/nixos/modules/flake/source-info.nix
+++ b/nixos/modules/flake/source-info.nix
@@ -11,14 +11,26 @@ in
     system.nixos.configuration.sourceInfo = mkOption {
       type = types.attrsOf types.anything;
       default = {};
-      example = "self.sourceInfo";
-      description = ''
+      example = lib.literalExpression ''
+      {
+        inputs.nixpkgs.url = ...;
+        outputs = { self, nixpkgs }: {
+          nixosConfigurations = {
+            host = nixpkgs.lib.nixosSystem {
+              modules = [
+                { system.nixos.configuration.sourceInfo = self.sourceInfo; }
+              ] ++ ...;
+            };
+          };
+        };
+      }
+      '';
+      description = lib.mdDoc ''
         The source information of a flake-based NixOS configuration.
-        If set, the attribute <literal>configurationRevision</literal>
-        will appear properly in the output of
-        <literal>nixos-version --json</literal>.
+        If set, the attribute `configurationRevision` will appear
+        properly in the output of `nixos-version --json`.
 
-        Caution: Setting this option may result in unnecessary
+        **Caution:** Setting this option may result in unnecessary
         re-deployments if the flake repository changes but the
         specific system configuration does not change.
       '';
