From: "Archit Gupta" <archit@accelbread.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tpm2: fix unconfigured fapi-config.json
Date: Fri, 30 Jun 2023 21:43:41 +0000
Message-ID: <240800.patch.dfd28871f419@nixpkgs.nixlore.dev>
In-Reply-To: <240800@nixpkgs.nixlore.dev>
References: <240800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240800/commits/dfd28871f41951ea21ce2645f48d8404e3185b74
X-GitHub-Login: accelbread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When TSS2_FAPICONF is not set, the fapi-config.json from the package is
used.

This causes failures due to attempted writes to the nix store as the
paths in that file have been substituted (profile_dir needs substitution
but system_dir and log_dir do not).

Additionally, the tcti is not configured in the default file, and should
be set to same value as TPM2TOOLS_TCTI/TPM2_PKCS11_TCTI.

Fixes https://github.com/NixOS/nixpkgs/issues/192771
---
 nixos/modules/security/tpm2.nix | 23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/security/tpm2.nix b/nixos/modules/security/tpm2.nix
index 708c3a69d174..888ad3618e17 100644
--- a/nixos/modules/security/tpm2.nix
+++ b/nixos/modules/security/tpm2.nix
@@ -81,6 +81,7 @@ in {
           The variables are
           - `TPM2TOOLS_TCTI`
           - `TPM2_PKCS11_TCTI`
+          - `TSS2_FAPICONF`
         '';
         type = lib.types.bool;
         default = false;
@@ -139,17 +140,21 @@ in {
       };
       users.groups.${cfg.tssGroup} = lib.mkIf (cfg.tssGroup == "tss") {};
 
-      environment.variables = lib.mkIf cfg.tctiEnvironment.enable (
-        lib.attrsets.genAttrs [
-          "TPM2TOOLS_TCTI"
-          "TPM2_PKCS11_TCTI"
-        ] (_: ''${cfg.tctiEnvironment.interface}:${
-          if cfg.tctiEnvironment.interface == "tabrmd" then
+      environment.variables = let
+        tctiOption = if cfg.tctiEnvironment.interface == "tabrmd" then
             cfg.tctiEnvironment.tabrmdConf
           else
-            cfg.tctiEnvironment.deviceConf
-        }'')
-      );
+            cfg.tctiEnvironment.deviceConf;
+        tctiStr = "${cfg.tctiEnvironment.interface}:${tctiOption}";
+      in lib.mkIf cfg.tctiEnvironment.enable {
+        TPM2TOOLS_TCTI = tctiStr;
+        TPM2_PKCS11_TCTI = tctiStr;
+        TSS2_FAPICONF = pkgs.runCommand "fapi-config.json" { } ''
+          cp ${pkgs.tpm2-tss}/etc/tpm2-tss/fapi-config.json $out
+          sed -i 's|/nix/store/[^/]*/var|/var|' $out
+          sed -i 's|"tcti":.*$|"tcti": "${tctiStr}",|' $out
+        '';
+      };
     }
 
     (lib.mkIf cfg.abrmd.enable {
