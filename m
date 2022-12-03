From: "Jordan Doyle" <jordan@doyle.la>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/vector: allow package override
Date: Sat, 03 Dec 2022 14:41:20 +0000
Message-ID: <204295.patch.e90fbce7a93d@nixpkgs.nixlore.dev>
In-Reply-To: <204295@nixpkgs.nixlore.dev>
References: <204295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204295/commits/e90fbce7a93d11001ba4b2e1d0896d7e4ce5cad5
X-GitHub-Login: w4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/logging/vector.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/logging/vector.nix b/nixos/modules/services/logging/vector.nix
index 1803ea85e49c..d8413a85d79f 100644
--- a/nixos/modules/services/logging/vector.nix
+++ b/nixos/modules/services/logging/vector.nix
@@ -8,6 +8,13 @@ in
   options.services.vector = {
     enable = mkEnableOption (lib.mdDoc "Vector");
 
+    package = mkOption {
+      type = types.package;
+      default = pkgs.vector;
+      defaultText = literalExpression "pkgs.vector";
+      description = lib.mdDoc "Vector package to use";
+    };
+
     journaldAccess = mkOption {
       type = types.bool;
       default = false;
@@ -44,14 +51,14 @@ in
           conf = format.generate "vector.toml" cfg.settings;
           validateConfig = file:
           pkgs.runCommand "validate-vector-conf" {
-            nativeBuildInputs = [ pkgs.vector ];
+            nativeBuildInputs = [ cfg.package ];
           } ''
               vector validate --no-environment "${file}"
               ln -s "${file}" "$out"
             '';
         in
         {
-          ExecStart = "${pkgs.vector}/bin/vector --config ${validateConfig conf}";
+          ExecStart = "${cfg.package}/bin/vector --config ${validateConfig conf}";
           User = "vector";
           Group = "vector";
           Restart = "no";
