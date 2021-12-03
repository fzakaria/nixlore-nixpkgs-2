From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/33] nixos/top-level.nix: Add system.checks
Date: Fri, 03 Dec 2021 16:06:54 +0000
Message-ID: <148456.patch.6adab4ce541a@nixpkgs.nixlore.dev>
In-Reply-To: <148456@nixpkgs.nixlore.dev>
References: <148456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148456/commits/6adab4ce541a282d5a2a5bcc21c0e625d7b5ff20
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/activation/top-level.nix | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index 38e6e79f4264..f8208bc23d3e 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -113,8 +113,19 @@ in
       default = [];
       description = ''
         A list of packages that should be included in the system
-        closure but not otherwise made available to users. This is
-        primarily used by the installation tests.
+        closure but not otherwise made available to users.
+      '';
+    };
+
+    system.checks = mkOption {
+      type = types.listOf types.package;
+      default = [];
+      description = ''
+        A list of packages that are added as dependencies of the activation
+        script build, for the purpose of validating the configuration.
+
+        Unlike <literal>system.extraDependencies</literal>, these paths do not
+        become part of the runtime closure of the system.
       '';
     };
 
@@ -173,6 +184,8 @@ in
             "$out/configuration.nix"
         '';
 
+    system.systemBuilderAttrs.passedTests = concatStringsSep " " config.system.checks;
+
     system.build.toplevel = system;
 
     # Traditionally, the option default contained the logic for taking this from
